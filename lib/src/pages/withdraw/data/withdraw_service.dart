import 'dart:async';
import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import '../../../core/amount/amount_units.dart';
import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/chain/evm/evm_serialized_transaction_signer.dart';
import '../../../core/errors/dex_exception.dart';
import '../../../core/result.dart';
import '../../../core/storage/wallet_mnemonic_repository.dart';
import '../../assets/data/asset_chain_keys.dart';
import '../../assets/data/withdraw_request.dart';
import 'solana_treasury_withdraw_api.dart';

const String _hskNativeTokenAddress = 'hsk';
const String _erc20TransferSelector = 'a9059cbb';
const int _erc20TransferDataLength = 4 + 32 + 32;
const String _erc20TransferAbi = '''
[
  {
    "constant": true,
    "inputs": [{"name": "owner", "type": "address"}],
    "name": "balanceOf",
    "outputs": [{"name": "", "type": "uint256"}],
    "stateMutability": "view",
    "type": "function"
  },
  {
    "constant": false,
    "inputs": [
      {"name": "recipient", "type": "address"},
      {"name": "amount", "type": "uint256"}
    ],
    "name": "transfer",
    "outputs": [{"name": "", "type": "bool"}],
    "stateMutability": "nonpayable",
    "type": "function"
  }
]
''';

final Provider<DexWithdrawService> dexWithdrawServiceProvider =
    Provider<DexWithdrawService>((Ref ref) {
      return NetworkDexWithdrawService();
    });

abstract interface class DexWithdrawService {
  Future<String> submit(DexWithdrawRequest request);
}

/// Routes withdrawals by chain.
final class NetworkDexWithdrawService implements DexWithdrawService {
  NetworkDexWithdrawService({
    WalletMnemonicRepository? walletRepository,
    DexWithdrawService? evmService,
    DexWithdrawService? hashKeyTreasuryService,
  }) : _evmService =
           evmService ??
           EvmRpcWithdrawService(walletRepository: walletRepository),
       _hashKeyTreasuryService =
           hashKeyTreasuryService ??
           HashKeyTreasuryWithdrawService(walletRepository: walletRepository);

  final DexWithdrawService _evmService;
  final DexWithdrawService _hashKeyTreasuryService;

  @override
  Future<String> submit(DexWithdrawRequest request) async {
    if (request.chainKey == DexAssetChainKeys.hskMainnet) {
      return _hashKeyTreasuryService.submit(request);
    }
    if (!DexAssetChainKeys.isSolana(request.chainKey)) {
      return _evmService.submit(request);
    }
    throw const DexException('Solana is not supported yet.');
  }
}

final class EvmRpcWithdrawService implements DexWithdrawService {
  EvmRpcWithdrawService({
    WalletMnemonicRepository? walletRepository,
    http.Client? httpClient,
    Duration pollInterval = _pollInterval,
  }) : _walletRepository =
           walletRepository ?? KeychainWalletMnemonicRepository(),
       _externalHttpClient = httpClient,
       _configuredPollInterval = pollInterval;

  static const int _defaultNativeTransferGasLimit = 21000;
  static const int _pollRetries = 12;
  static const Duration _pollInterval = Duration(seconds: 2);

  final WalletMnemonicRepository _walletRepository;
  final http.Client? _externalHttpClient;
  final Duration _configuredPollInterval;

  @override
  Future<String> submit(DexWithdrawRequest request) async {
    final EvmChainConfig chain = EvmChainRegistry.resolve(request.chainKey);
    final String toAddress = request.toAddress.trim();
    if (!EvmAccount.isValidAddress(toAddress)) {
      throw const DexException('Invalid recipient address.');
    }

    final WalletCredential credential = await _requireWalletCredential(
      walletRepository: _walletRepository,
    );
    final EvmAccount account = await _resolveEvmAccount(
      credential: credential,
      chain: chain,
    );
    final String fromAddress = account.address;
    final String requestedFrom = request.fromAddress.trim();
    if (requestedFrom.isNotEmpty &&
        requestedFrom.toLowerCase() != fromAddress.toLowerCase()) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    final int decimals = request.assetDecimals > 0 ? request.assetDecimals : 18;
    final BigInt amountWei = _toBaseUnits(
      rawAmount: _resolveDisplayAmountText(request),
      decimals: decimals,
    );
    if (amountWei <= BigInt.zero) {
      throw const DexException('Invalid withdrawal amount.');
    }
    final String? tokenAddress = request.isNative
        ? null
        : _requireTokenAddress(request);

    final http.Client httpClient = _externalHttpClient ?? http.Client();
    final Web3Client client = Web3Client(chain.rpcUrl, httpClient);
    try {
      final EthereumAddress sender = EthereumAddress.fromHex(fromAddress);
      final EthereumAddress recipient = EthereumAddress.fromHex(toAddress);
      final EtherAmount gasPrice = await client.getGasPrice();
      if (!request.isNative) {
        return await _submitTokenTransfer(
          account: account,
          chain: chain,
          client: client,
          sender: sender,
          recipient: recipient,
          amountBaseUnits: amountWei,
          tokenAddress: tokenAddress!,
          gasPrice: gasPrice,
        );
      }

      final EtherAmount balance = await client.getBalance(sender);

      BigInt gasLimit = BigInt.from(_defaultNativeTransferGasLimit);
      try {
        final BigInt estimatedGas = await client.estimateGas(
          sender: sender,
          to: recipient,
          value: EtherAmount.inWei(amountWei),
        );
        if (estimatedGas > BigInt.zero) {
          gasLimit = estimatedGas;
        }
      } catch (_) {}

      final BigInt feeWei = gasPrice.getInWei * gasLimit;
      final BigInt requiredWei = amountWei + feeWei;
      if (balance.getInWei < requiredWei) {
        throw const DexException(
          'Insufficient balance to cover amount and network fee.',
        );
      }

      final String txId = await client.sendTransaction(
        EthPrivateKey.fromHex(account.privateKeyHex),
        Transaction(
          from: sender,
          to: recipient,
          value: EtherAmount.inWei(amountWei),
          gasPrice: gasPrice,
          maxGas: gasLimit.toInt(),
        ),
        chainId: chain.chainId,
      );

      await _waitEvmConfirmed(client, txId);
      return txId;
    } finally {
      await client.dispose();
      if (_externalHttpClient == null) {
        httpClient.close();
      }
    }
  }

  Future<String> _submitTokenTransfer({
    required EvmAccount account,
    required EvmChainConfig chain,
    required Web3Client client,
    required EthereumAddress sender,
    required EthereumAddress recipient,
    required BigInt amountBaseUnits,
    required String tokenAddress,
    required EtherAmount gasPrice,
  }) async {
    final EthereumAddress token = EthereumAddress.fromHex(tokenAddress);
    final DeployedContract contract = DeployedContract(
      ContractAbi.fromJson(_erc20TransferAbi, 'ERC20'),
      token,
    );
    final ContractFunction balanceOf = contract.function('balanceOf');
    final ContractFunction transfer = contract.function('transfer');

    final BigInt tokenBalance = await _readTokenBalance(
      client: client,
      contract: contract,
      function: balanceOf,
      owner: sender,
    );
    if (tokenBalance < amountBaseUnits) {
      throw const DexException('Insufficient token balance.');
    }

    late final BigInt estimatedGas;
    try {
      estimatedGas = await client.estimateGas(
        sender: sender,
        to: token,
        data: transfer.encodeCall(<dynamic>[recipient, amountBaseUnits]),
      );
      if (estimatedGas <= BigInt.zero) {
        throw const DexException('Unable to estimate token transfer gas.');
      }
      final BigInt feeWei = gasPrice.getInWei * estimatedGas;
      final EtherAmount nativeBalance = await client.getBalance(sender);
      if (nativeBalance.getInWei < feeWei) {
        throw const DexException('Insufficient balance to cover network fee.');
      }
    } on DexException {
      rethrow;
    } catch (_) {
      throw const DexException('Unable to estimate token transfer gas.');
    }

    final String txId = await client.sendTransaction(
      EthPrivateKey.fromHex(account.privateKeyHex),
      Transaction.callContract(
        contract: contract,
        function: transfer,
        parameters: <dynamic>[recipient, amountBaseUnits],
        from: sender,
        gasPrice: gasPrice,
        maxGas: estimatedGas.toInt(),
      ),
      chainId: chain.chainId,
    );

    await _waitEvmConfirmed(client, txId);
    return txId;
  }

  Future<BigInt> _readTokenBalance({
    required Web3Client client,
    required DeployedContract contract,
    required ContractFunction function,
    required EthereumAddress owner,
  }) async {
    final List<dynamic> response = await client.call(
      contract: contract,
      function: function,
      params: <dynamic>[owner],
    );
    if (response.isEmpty || response.first is! BigInt) {
      throw const DexException('Invalid token balance response.');
    }
    return response.first as BigInt;
  }

  Future<void> _waitEvmConfirmed(Web3Client client, String txId) async {
    for (int attempt = 0; attempt < _pollRetries; attempt++) {
      final TransactionReceipt? receipt = await client.getTransactionReceipt(
        txId,
      );
      if (receipt != null) {
        if (receipt.status == false) {
          throw const DexException('Transaction failed on-chain.');
        }
        return;
      }
      await Future<void>.delayed(_configuredPollInterval);
    }
    throw DexException(
      'Transaction submitted but confirmation timed out. TxHash: $txId',
    );
  }
}

final class HashKeyTreasuryWithdrawService implements DexWithdrawService {
  HashKeyTreasuryWithdrawService({
    WalletMnemonicRepository? walletRepository,
    TreasuryWithdrawSource? withdrawSource,
    EvmSerializedTransactionSigner? transactionSigner,
    EvmUnsignedTransactionDecoder? transactionDecoder,
  }) : _walletRepository =
           walletRepository ?? KeychainWalletMnemonicRepository(),
       _withdrawSource = withdrawSource ?? TreasuryWithdrawApi(),
       _transactionSigner =
           transactionSigner ?? const DefaultEvmSerializedTransactionSigner(),
       _transactionDecoder =
           transactionDecoder ?? const DefaultEvmUnsignedTransactionDecoder();

  final WalletMnemonicRepository _walletRepository;
  final TreasuryWithdrawSource _withdrawSource;
  final EvmSerializedTransactionSigner _transactionSigner;
  final EvmUnsignedTransactionDecoder _transactionDecoder;

  @override
  Future<String> submit(DexWithdrawRequest request) async {
    if (request.chainKey != DexAssetChainKeys.hskMainnet) {
      throw const DexException(
        'HashKey treasury withdrawals only support HashKey.',
      );
    }

    final String toAddress = request.toAddress.trim();
    if (!EvmAccount.isValidAddress(toAddress)) {
      throw const DexException('Invalid recipient address.');
    }

    final WalletCredential credential = await _requireWalletCredential(
      walletRepository: _walletRepository,
    );
    final EvmChainConfig chain = EvmChainRegistry.resolve(request.chainKey);
    final EvmAccount account = await _resolveEvmAccount(
      credential: credential,
      chain: chain,
    );
    final String requestedFrom = request.fromAddress.trim();
    if (requestedFrom.isNotEmpty &&
        requestedFrom.toLowerCase() != account.address.toLowerCase()) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    final int decimals = request.assetDecimals > 0 ? request.assetDecimals : 18;
    final BigInt amountWei = _toBaseUnits(
      rawAmount: _resolveDisplayAmountText(request),
      decimals: decimals,
    );
    if (amountWei <= BigInt.zero) {
      throw const DexException('Invalid withdrawal amount.');
    }

    final TreasuryBuildResult build = await _buildWithdrawal(
      request: request,
      account: account,
    );
    final EvmUnsignedTransaction unsignedTransaction = _transactionDecoder
        .decodeSerializedTransaction(
          account: account,
          chain: chain,
          serializedTransaction: build.unsignedTransaction,
          encoding: build.unsignedTransactionEncoding,
          metadata: build.buildMetadata,
        );
    _validateWithdrawalIntent(
      request: request,
      account: account,
      transaction: unsignedTransaction,
      amountBaseUnits: amountWei,
    );
    final String signedTransaction = await _transactionSigner
        .signUnsignedTransaction(
          account: account,
          chain: chain,
          unsignedTransaction: unsignedTransaction,
          encoding: build.unsignedTransactionEncoding,
        );
    final TreasurySubmitResult submission = await _submitWithdrawal(
      build: build,
      signedTransaction: signedTransaction,
    );
    final String txHash = submission.chainTxHash.trim();
    if (txHash.isEmpty) {
      throw const DexException(
        'HashKey withdrawal succeeded without a chain transaction hash.',
      );
    }
    return txHash;
  }

  void _validateWithdrawalIntent({
    required DexWithdrawRequest request,
    required EvmAccount account,
    required EvmUnsignedTransaction transaction,
    required BigInt amountBaseUnits,
  }) {
    if (!_sameEvmAddress(transaction.from, account.address)) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    if (request.isNative) {
      _requireTransactionTo(
        transaction,
        request.toAddress,
        'Withdrawal transaction recipient mismatch.',
      );
      if (transaction.valueWei != amountBaseUnits) {
        throw const DexException('Withdrawal transaction amount mismatch.');
      }
      if (transaction.data.isNotEmpty) {
        throw const DexException(
          'Native withdrawal transaction must not include calldata.',
        );
      }
      return;
    }

    _requireTransactionTo(
      transaction,
      _requireTokenAddress(request),
      'Withdrawal token contract mismatch.',
    );
    if (transaction.valueWei != BigInt.zero) {
      throw const DexException('Token withdrawal transaction value mismatch.');
    }
    _validateErc20TransferData(
      data: transaction.data,
      expectedRecipient: request.toAddress,
      expectedAmountBaseUnits: amountBaseUnits,
    );
  }

  void _validateErc20TransferData({
    required Uint8List data,
    required String expectedRecipient,
    required BigInt expectedAmountBaseUnits,
  }) {
    if (data.length != _erc20TransferDataLength) {
      throw const DexException(
        'Token withdrawal transaction calldata mismatch.',
      );
    }
    final String selector = bytesToHex(
      data.sublist(0, 4),
      padToEvenLength: true,
    );
    if (selector.toLowerCase() != _erc20TransferSelector) {
      throw const DexException('Token withdrawal method mismatch.');
    }

    final Uint8List recipientWord = data.sublist(4, 36);
    final bool hasInvalidPadding = recipientWord
        .sublist(0, 12)
        .any((int byte) => byte != 0);
    if (hasInvalidPadding) {
      throw const DexException('Token withdrawal recipient mismatch.');
    }
    final EthereumAddress recipient = EthereumAddress.fromHex(
      bytesToHex(
        recipientWord.sublist(12),
        include0x: true,
        padToEvenLength: true,
      ),
    );
    if (!_sameEvmAddress(recipient, expectedRecipient)) {
      throw const DexException('Token withdrawal recipient mismatch.');
    }

    final BigInt amount = bytesToUnsignedInt(
      Uint8List.fromList(data.sublist(36, 68)),
    );
    if (amount != expectedAmountBaseUnits) {
      throw const DexException('Token withdrawal amount mismatch.');
    }
  }

  void _requireTransactionTo(
    EvmUnsignedTransaction transaction,
    String expectedAddress,
    String errorMessage,
  ) {
    final EthereumAddress? to = transaction.to;
    if (to == null || !_sameEvmAddress(to, expectedAddress)) {
      throw DexException(errorMessage);
    }
  }

  Future<TreasuryBuildResult> _buildWithdrawal({
    required DexWithdrawRequest request,
    required EvmAccount account,
  }) async {
    final Result<TreasuryBuildResult> result = await _withdrawSource
        .buildWithdrawal(
          TreasuryBuildWithdrawalRequest(
            chain: 'hashkey',
            sourceAddress: account.address,
            destinationAddress: request.toAddress.trim(),
            tokenAddress: _resolveHashKeyTokenAddress(request),
            amount: _resolveDisplayAmountText(request),
            chainSpecific: request.chainSpecific,
          ),
        );
    return result.when(
      success: (TreasuryBuildResult value) => value,
      failure: (DexFailure failure) => throw DexException(
        failure.message,
        cause: failure.error,
        stackTrace: failure.stackTrace,
      ),
    );
  }

  Future<TreasurySubmitResult> _submitWithdrawal({
    required TreasuryBuildResult build,
    required String signedTransaction,
  }) async {
    final Result<TreasurySubmitResult> result = await _withdrawSource
        .submitWithdrawal(
          TreasurySubmitWithdrawalRequest(
            transferId: build.transferId,
            signedTransaction: signedTransaction,
            signedTransactionEncoding: build.unsignedTransactionEncoding,
          ),
        );
    return result.when(
      success: (TreasurySubmitResult value) => value,
      failure: (DexFailure failure) => throw DexException(
        failure.message,
        cause: failure.error,
        stackTrace: failure.stackTrace,
      ),
    );
  }
}

String _resolveHashKeyTokenAddress(DexWithdrawRequest request) {
  if (request.isNative) {
    return _hskNativeTokenAddress;
  }
  return _requireTokenAddress(request);
}

String _requireTokenAddress(DexWithdrawRequest request) {
  final String tokenAddress = request.tokenAddress?.trim() ?? '';
  if (!EvmAccount.isValidAddress(tokenAddress)) {
    throw const DexException('Token address is required.');
  }
  return tokenAddress;
}

bool _sameEvmAddress(EthereumAddress address, String expectedAddress) {
  return address.eip55With0x.toLowerCase() ==
      expectedAddress.trim().toLowerCase();
}

Future<WalletCredential> _requireWalletCredential({
  required WalletMnemonicRepository walletRepository,
}) async {
  final WalletCredential? credential = await walletRepository
      .readWalletCredential();
  if (credential == null) {
    throw const DexException('Local wallet is unavailable.');
  }
  return credential;
}

Future<EvmAccount> _resolveEvmAccount({
  required WalletCredential credential,
  required EvmChainConfig chain,
}) async {
  return switch (credential) {
    MnemonicWalletCredential(:final String mnemonic) => EvmAccount.fromMnemonic(
      mnemonic,
      chain: chain,
    ),
  };
}

String _resolveDisplayAmountText(DexWithdrawRequest request) {
  final String amountText = request.amountText.trim();
  if (amountText.isNotEmpty) {
    return amountText;
  }
  return request.amount.toString();
}

BigInt _toBaseUnits({required String rawAmount, required int decimals}) {
  final BigInt? parsed = DexAmountUnits.parseAmountTextToBaseUnits(
    rawAmount,
    decimals: decimals,
  );
  if (parsed == null) {
    throw const DexException('Invalid withdrawal amount.');
  }
  return parsed;
}
