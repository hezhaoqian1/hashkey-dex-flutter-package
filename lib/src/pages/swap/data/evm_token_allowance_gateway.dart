import 'dart:async';

import 'package:http/http.dart' as http;
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/errors/dex_exception.dart';

const String _erc20AllowanceApprovalAbi = '''
[
  {
    "constant": true,
    "inputs": [
      {"name": "owner", "type": "address"},
      {"name": "spender", "type": "address"}
    ],
    "name": "allowance",
    "outputs": [{"name": "", "type": "uint256"}],
    "stateMutability": "view",
    "type": "function"
  },
  {
    "constant": false,
    "inputs": [
      {"name": "spender", "type": "address"},
      {"name": "amount", "type": "uint256"}
    ],
    "name": "approve",
    "outputs": [{"name": "", "type": "bool"}],
    "stateMutability": "nonpayable",
    "type": "function"
  }
]
''';

/// Ensures an ERC-20 allowance before an EVM swap transaction is signed.
abstract interface class EvmTokenAllowanceGateway {
  Future<List<String>> ensureAllowance({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String tokenAddress,
    required String spenderAddress,
    required BigInt requiredAmount,
  });
}

/// Reads and updates ERC-20 allowances through the configured chain RPC.
final class RpcEvmTokenAllowanceGateway implements EvmTokenAllowanceGateway {
  RpcEvmTokenAllowanceGateway({
    http.Client? httpClient,
    Web3Client Function(EvmChainConfig chain, http.Client httpClient)?
    clientFactory,
    int pollRetries = 12,
    Duration pollInterval = const Duration(seconds: 2),
  }) : _externalHttpClient = httpClient,
       _clientFactory = clientFactory ?? _defaultClientFactory,
       _pollRetries = pollRetries,
       _pollInterval = pollInterval;

  final http.Client? _externalHttpClient;
  final Web3Client Function(EvmChainConfig chain, http.Client httpClient)
  _clientFactory;
  final int _pollRetries;
  final Duration _pollInterval;

  @override
  Future<List<String>> ensureAllowance({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String tokenAddress,
    required String spenderAddress,
    required BigInt requiredAmount,
  }) async {
    if (requiredAmount <= BigInt.zero) {
      throw const DexException('Invalid swap approval amount.');
    }
    if (!EvmAccount.isValidAddress(tokenAddress) ||
        !EvmAccount.isValidAddress(spenderAddress)) {
      throw const DexException('Invalid swap approval payload.');
    }

    final http.Client httpClient = _externalHttpClient ?? http.Client();
    final Web3Client client = _clientFactory(chain, httpClient);
    try {
      final EthereumAddress owner = account.ethereumAddress;
      final EthereumAddress token = EthereumAddress.fromHex(tokenAddress);
      final EthereumAddress spender = EthereumAddress.fromHex(spenderAddress);
      final DeployedContract contract = DeployedContract(
        ContractAbi.fromJson(_erc20AllowanceApprovalAbi, 'ERC20'),
        token,
      );
      final ContractFunction allowance = contract.function('allowance');
      final ContractFunction approve = contract.function('approve');
      final BigInt currentAllowance = await _readAllowance(
        client: client,
        contract: contract,
        function: allowance,
        owner: owner,
        spender: spender,
      );
      if (currentAllowance >= requiredAmount) {
        return const <String>[];
      }

      final List<String> txHashes = <String>[];
      if (currentAllowance > BigInt.zero) {
        txHashes.add(
          await _sendApproval(
            client: client,
            account: account,
            chain: chain,
            contract: contract,
            function: approve,
            spender: spender,
            amount: BigInt.zero,
          ),
        );
      }

      txHashes.add(
        await _sendApproval(
          client: client,
          account: account,
          chain: chain,
          contract: contract,
          function: approve,
          spender: spender,
          amount: requiredAmount,
        ),
      );
      final BigInt updatedAllowance = await _readAllowance(
        client: client,
        contract: contract,
        function: allowance,
        owner: owner,
        spender: spender,
      );
      if (updatedAllowance < requiredAmount) {
        throw const DexException('Swap approval allowance was not updated.');
      }
      return List<String>.unmodifiable(txHashes);
    } finally {
      await client.dispose();
      if (_externalHttpClient == null) {
        httpClient.close();
      }
    }
  }

  static Web3Client _defaultClientFactory(
    EvmChainConfig chain,
    http.Client httpClient,
  ) {
    return Web3Client(chain.rpcUrl, httpClient);
  }

  Future<BigInt> _readAllowance({
    required Web3Client client,
    required DeployedContract contract,
    required ContractFunction function,
    required EthereumAddress owner,
    required EthereumAddress spender,
  }) async {
    final List<dynamic> response = await client.call(
      contract: contract,
      function: function,
      params: <dynamic>[owner, spender],
    );
    if (response.isEmpty || response.first is! BigInt) {
      throw const DexException('Invalid swap allowance response.');
    }
    return response.first as BigInt;
  }

  Future<String> _sendApproval({
    required Web3Client client,
    required EvmAccount account,
    required EvmChainConfig chain,
    required DeployedContract contract,
    required ContractFunction function,
    required EthereumAddress spender,
    required BigInt amount,
  }) async {
    final EtherAmount gasPrice = await client.getGasPrice();
    final String txHash = await client.sendTransaction(
      EthPrivateKey.fromHex(account.privateKeyHex),
      Transaction.callContract(
        contract: contract,
        function: function,
        parameters: <dynamic>[spender, amount],
        from: account.ethereumAddress,
        gasPrice: gasPrice,
      ),
      chainId: chain.chainId,
    );
    await _waitConfirmed(client, txHash);
    return txHash;
  }

  Future<void> _waitConfirmed(Web3Client client, String txHash) async {
    for (int attempt = 0; attempt < _pollRetries; attempt++) {
      final TransactionReceipt? receipt = await client.getTransactionReceipt(
        txHash,
      );
      if (receipt != null) {
        if (receipt.status == false) {
          throw const DexException('Swap approval failed on-chain.');
        }
        return;
      }
      await Future<void>.delayed(_pollInterval);
    }
    throw DexException(
      'Swap approval submitted but confirmation timed out. TxHash: $txHash',
    );
  }
}
