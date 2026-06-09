import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/evm/evm_account.dart';
import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/chain/evm/evm_serialized_transaction_signer.dart';
import 'package:dex/src/core/errors/dex_exception.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/core/storage/wallet_mnemonic_repository.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/withdraw_request.dart';
import 'package:dex/src/pages/withdraw/data/solana_treasury_withdraw_api.dart';
import 'package:dex/src/pages/withdraw/data/withdraw_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

void main() {
  test(
    'network service routes HashKey token withdrawal to treasury service',
    () async {
      final _RecordingWithdrawService evmService = _RecordingWithdrawService(
        result: 'evm-token-hash',
      );
      final _RecordingWithdrawService hashKeyTreasuryService =
          _RecordingWithdrawService(result: 'hsk-token-hash');
      final DexWithdrawService service = NetworkDexWithdrawService(
        evmService: evmService,
        hashKeyTreasuryService: hashKeyTreasuryService,
      );
      final DexWithdrawRequest request = _buildRequest(
        assetId: 'hsk-usdt',
        assetSymbol: 'USDT',
        chainKey: DexAssetChainKeys.hskMainnet,
        tokenAddress: '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029',
        fromAddress: '0x9858EfFD232B4033E47d90003D41EC34EcaEda94',
        toAddress: '0x9858EfFD232B4033E47d90003D41EC34EcaEda94',
        amount: Decimal.one,
        amountText: '1',
        assetDecimals: 6,
        isNative: false,
      );

      final String result = await service.submit(request);

      expect(result, 'hsk-token-hash');
      expect(evmService.callCount, 0);
      expect(hashKeyTreasuryService.callCount, 1);
      expect(hashKeyTreasuryService.lastRequest, request);
    },
  );

  test('withdraw service rejects invalid EVM recipient address', () async {
    final DexWithdrawService service = NetworkDexWithdrawService(
      walletRepository: _FakeWalletMnemonicRepository(
        const MnemonicWalletCredential(_validMnemonic),
      ),
    );

    await expectLater(
      () => service.submit(
        _buildRequest(
          assetId: 'hsk',
          assetSymbol: 'HSK',
          chainKey: DexAssetChainKeys.hskMainnet,
          fromAddress: '0x9858EfFD232B4033E47d90003D41EC34EcaEda94',
          toAddress: 'invalid-address',
          amount: Decimal.one,
          amountText: '1',
          assetDecimals: 18,
        ),
      ),
      throwsA(isA<DexException>()),
    );
  });

  test(
    'network service rejects Solana withdrawals while unsupported',
    () async {
      final _RecordingWithdrawService evmService = _RecordingWithdrawService(
        result: 'evm-hash',
      );
      final _RecordingWithdrawService hashKeyTreasuryService =
          _RecordingWithdrawService(result: 'hsk-hash');
      final DexWithdrawService service = NetworkDexWithdrawService(
        evmService: evmService,
        hashKeyTreasuryService: hashKeyTreasuryService,
      );

      await expectLater(
        service.submit(
          _buildRequest(
            assetId: 'sol',
            assetSymbol: 'SOL',
            chainKey: DexAssetChainKeys.solanaMainnet,
            fromAddress: '',
            toAddress: 'So11111111111111111111111111111111111111112',
            amount: Decimal.one,
            amountText: '1',
            assetDecimals: 9,
          ),
        ),
        throwsA(isA<DexException>()),
      );

      expect(evmService.callCount, 0);
      expect(hashKeyTreasuryService.callCount, 0);
    },
  );

  test('network service routes HSK withdrawal to treasury service', () async {
    final _RecordingWithdrawService evmService = _RecordingWithdrawService(
      result: 'evm-hash',
    );
    final _RecordingWithdrawService hashKeyTreasuryService =
        _RecordingWithdrawService(result: 'hsk-hash');
    final DexWithdrawService service = NetworkDexWithdrawService(
      evmService: evmService,
      hashKeyTreasuryService: hashKeyTreasuryService,
    );

    final String result = await service.submit(
      _buildRequest(
        assetId: 'hsk',
        assetSymbol: 'HSK',
        chainKey: DexAssetChainKeys.hskMainnet,
        fromAddress: '',
        toAddress: '0x9858EfFD232B4033E47d90003D41EC34EcaEda94',
        amount: Decimal.one,
        amountText: '1',
        assetDecimals: 18,
      ),
    );

    expect(result, 'hsk-hash');
    expect(evmService.callCount, 0);
    expect(hashKeyTreasuryService.callCount, 1);
  });

  test(
    'network service routes non-HashKey token withdrawal to EVM service',
    () async {
      final _RecordingWithdrawService evmService = _RecordingWithdrawService(
        result: 'evm-token-hash',
      );
      final _RecordingWithdrawService hashKeyTreasuryService =
          _RecordingWithdrawService(result: 'hsk-token-hash');
      final DexWithdrawService service = NetworkDexWithdrawService(
        evmService: evmService,
        hashKeyTreasuryService: hashKeyTreasuryService,
      );

      final DexWithdrawRequest request = _buildRequest(
        assetId: 'eth-usdt',
        assetSymbol: 'USDT',
        chainKey: DexAssetChainKeys.ethereumMainnet,
        tokenAddress: '0xdAC17F958D2ee523a2206206994597C13D831ec7',
        fromAddress: '',
        toAddress: '0x9858EfFD232B4033E47d90003D41EC34EcaEda94',
        amount: Decimal.one,
        amountText: '1',
        assetDecimals: 6,
        isNative: false,
      );
      final String result = await service.submit(request);

      expect(result, 'evm-token-hash');
      expect(evmService.callCount, 1);
      expect(evmService.lastRequest, request);
      expect(hashKeyTreasuryService.callCount, 0);
    },
  );

  test('treasury HashKey service runs build sign submit flow', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    final String toAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';
    final BigInt amountBaseUnits = BigInt.parse('250000000000000000');
    final _FakeTreasuryWithdrawSource source = _FakeTreasuryWithdrawSource(
      buildResult: Success<TreasuryBuildResult>(
        TreasuryBuildResult(
          transferId: 'hsk-transfer-1',
          status: TreasuryWithdrawalStatus.awaitingSignature,
          unsignedTransaction: '0xzz',
          chain: 'hashkey',
          unsignedTransactionEncoding: 'hex',
          buildMetadata: _nativeBuildMetadata(
            account: account,
            toAddress: toAddress,
            valueWei: amountBaseUnits,
          ),
        ),
      ),
      submitResult: Success<TreasurySubmitResult>(
        TreasurySubmitResult(
          transferId: 'hsk-transfer-1',
          status: TreasuryWithdrawalStatus.submitted,
          chainTxHash: '0xhash',
          chain: 'hashkey',
        ),
      ),
    );
    final _FakeEvmSerializedTransactionSigner signer =
        _FakeEvmSerializedTransactionSigner(result: '0xsigned');
    final DexWithdrawService service = HashKeyTreasuryWithdrawService(
      walletRepository: _FakeWalletMnemonicRepository(
        const MnemonicWalletCredential(_validMnemonic),
      ),
      withdrawSource: source,
      transactionSigner: signer,
    );

    final String txHash = await service.submit(
      _buildRequest(
        assetId: 'hsk',
        assetSymbol: 'HSK',
        chainKey: DexAssetChainKeys.hskMainnet,
        fromAddress: account.address,
        toAddress: toAddress,
        amount: Decimal.parse('0.25'),
        amountText: '0.25',
        assetDecimals: 18,
        chainSpecific: <String, dynamic>{
          'gas_price_wei': '1200000000',
          'gas_limit': '21000',
        },
      ),
    );

    expect(txHash, '0xhash');
    expect(source.buildRequest?.chain, 'hashkey');
    expect(source.buildRequest?.sourceAddress, account.address);
    expect(source.buildRequest?.destinationAddress, toAddress);
    expect(source.buildRequest?.tokenAddress, 'hsk');
    expect(source.buildRequest?.amount, '0.25');
    expect(source.buildRequest?.chainSpecific, <String, dynamic>{
      'gas_price_wei': '1200000000',
      'gas_limit': '21000',
    });
    expect(signer.encoding, 'hex');
    expect(signer.chain, EvmChainRegistry.hskMainnet);
    expect(signer.unsignedTransaction?.valueWei, amountBaseUnits);
    expect(signer.unsignedTransaction?.data, isEmpty);
    expect(
      signer.unsignedTransaction?.to?.eip55With0x.toLowerCase(),
      toAddress.toLowerCase(),
    );
    expect(source.submitRequest?.transferId, 'hsk-transfer-1');
    expect(source.submitRequest?.signedTransaction, '0xsigned');
    expect(source.submitRequest?.signedTransactionEncoding, 'hex');
  });

  test(
    'treasury HashKey service builds ERC20 withdrawal with token address',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
      final String toAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';
      final BigInt amountBaseUnits = BigInt.from(1500000);
      final _FakeTreasuryWithdrawSource source = _FakeTreasuryWithdrawSource(
        buildResult: Success<TreasuryBuildResult>(
          TreasuryBuildResult(
            transferId: 'hsk-usdt-transfer-1',
            status: TreasuryWithdrawalStatus.awaitingSignature,
            unsignedTransaction: '0xzz',
            chain: 'hashkey',
            unsignedTransactionEncoding: 'hex',
            buildMetadata: _erc20BuildMetadata(
              account: account,
              tokenAddress: tokenAddress,
              recipientAddress: toAddress,
              amountBaseUnits: amountBaseUnits,
            ),
          ),
        ),
        submitResult: Success<TreasurySubmitResult>(
          TreasurySubmitResult(
            transferId: 'hsk-usdt-transfer-1',
            status: TreasuryWithdrawalStatus.submitted,
            chainTxHash: '0xtokenhash',
            chain: 'hashkey',
          ),
        ),
      );
      final _FakeEvmSerializedTransactionSigner signer =
          _FakeEvmSerializedTransactionSigner(result: '0xsignedtoken');
      final DexWithdrawService service = HashKeyTreasuryWithdrawService(
        walletRepository: _FakeWalletMnemonicRepository(
          const MnemonicWalletCredential(_validMnemonic),
        ),
        withdrawSource: source,
        transactionSigner: signer,
      );

      final String txHash = await service.submit(
        _buildRequest(
          assetId: 'hsk-usdt',
          assetSymbol: 'USDT',
          chainKey: DexAssetChainKeys.hskMainnet,
          tokenAddress: tokenAddress,
          fromAddress: account.address,
          toAddress: toAddress,
          amount: Decimal.parse('1.5'),
          amountText: '1.5',
          assetDecimals: 6,
          isNative: false,
          chainSpecific: <String, dynamic>{'gas_limit': '65000'},
        ),
      );

      expect(txHash, '0xtokenhash');
      expect(source.buildRequest?.chain, 'hashkey');
      expect(source.buildRequest?.sourceAddress, account.address);
      expect(source.buildRequest?.destinationAddress, toAddress);
      expect(source.buildRequest?.tokenAddress, tokenAddress);
      expect(source.buildRequest?.amount, '1.5');
      expect(source.buildRequest?.chainSpecific, <String, dynamic>{
        'gas_limit': '65000',
      });
      expect(signer.encoding, 'hex');
      expect(signer.chain, EvmChainRegistry.hskMainnet);
      expect(signer.unsignedTransaction?.valueWei, BigInt.zero);
      expect(signer.unsignedTransaction?.data.length, 68);
      expect(
        signer.unsignedTransaction?.to?.eip55With0x.toLowerCase(),
        tokenAddress.toLowerCase(),
      );
      expect(source.submitRequest?.transferId, 'hsk-usdt-transfer-1');
      expect(source.submitRequest?.signedTransaction, '0xsignedtoken');
      expect(source.submitRequest?.signedTransactionEncoding, 'hex');
    },
  );

  test(
    'treasury HashKey service rejects native tx intent mismatches',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final String toAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';
      final BigInt amountBaseUnits = BigInt.parse('250000000000000000');
      final DexWithdrawRequest request = _buildRequest(
        assetId: 'hsk',
        assetSymbol: 'HSK',
        chainKey: DexAssetChainKeys.hskMainnet,
        fromAddress: account.address,
        toAddress: toAddress,
        amount: Decimal.parse('0.25'),
        amountText: '0.25',
        assetDecimals: 18,
      );
      final List<Map<String, dynamic>> rejectedMetadata =
          <Map<String, dynamic>>[
            _nativeBuildMetadata(
              account: account,
              toAddress: toAddress,
              valueWei: amountBaseUnits,
              transactionToAddress:
                  '0x0000000000000000000000000000000000000001',
            ),
            _nativeBuildMetadata(
              account: account,
              toAddress: toAddress,
              valueWei: amountBaseUnits,
              transactionValueWei: amountBaseUnits + BigInt.one,
            ),
            _nativeBuildMetadata(
              account: account,
              toAddress: toAddress,
              valueWei: amountBaseUnits,
              data: '0x1234',
            ),
            _nativeBuildMetadata(
              account: account,
              toAddress: toAddress,
              valueWei: amountBaseUnits,
              fromAddress: '0x0000000000000000000000000000000000000001',
            ),
            _nativeBuildMetadata(
              account: account,
              toAddress: toAddress,
              valueWei: amountBaseUnits,
              chainId: 1,
            ),
          ];

      for (final Map<String, dynamic> metadata in rejectedMetadata) {
        await _expectTreasuryIntentRejected(
          account: account,
          request: request,
          buildMetadata: metadata,
        );
      }
    },
  );

  test('treasury HashKey service validates raw unsigned tx intent', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    final String toAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';
    final BigInt amountBaseUnits = BigInt.parse('250000000000000000');
    final Transaction unsafeTransaction = Transaction(
      from: account.ethereumAddress,
      to: EthereumAddress.fromHex('0x0000000000000000000000000000000000000001'),
      value: EtherAmount.inWei(amountBaseUnits),
      gasPrice: EtherAmount.inWei(BigInt.from(1000000000)),
      maxGas: 21000,
      nonce: 1,
      data: hexToBytes('0x'),
    );
    final String unsignedTransaction = bytesToHex(
      unsafeTransaction.getUnsignedSerialized(
        chainId: EvmChainRegistry.hskMainnet.chainId,
      ),
      include0x: true,
      padToEvenLength: true,
    );
    final DexWithdrawRequest request = _buildRequest(
      assetId: 'hsk',
      assetSymbol: 'HSK',
      chainKey: DexAssetChainKeys.hskMainnet,
      fromAddress: account.address,
      toAddress: toAddress,
      amount: Decimal.parse('0.25'),
      amountText: '0.25',
      assetDecimals: 18,
    );

    await _expectTreasuryIntentRejected(
      account: account,
      request: request,
      unsignedTransaction: unsignedTransaction,
      buildMetadata: <String, dynamic>{
        'chain_id': EvmChainRegistry.hskMainnet.chainId,
        'from': account.address,
      },
    );
  });

  test('treasury HashKey service rejects ERC20 tx intent mismatches', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    final String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    final String toAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';
    final BigInt amountBaseUnits = BigInt.from(1500000);
    final DexWithdrawRequest request = _buildRequest(
      assetId: 'hsk-usdt',
      assetSymbol: 'USDT',
      chainKey: DexAssetChainKeys.hskMainnet,
      tokenAddress: tokenAddress,
      fromAddress: account.address,
      toAddress: toAddress,
      amount: Decimal.parse('1.5'),
      amountText: '1.5',
      assetDecimals: 6,
      isNative: false,
    );
    final List<Map<String, dynamic>> rejectedMetadata = <Map<String, dynamic>>[
      _erc20BuildMetadata(
        account: account,
        tokenAddress: tokenAddress,
        recipientAddress: toAddress,
        amountBaseUnits: amountBaseUnits,
        transactionTokenAddress: '0x0000000000000000000000000000000000000001',
      ),
      _erc20BuildMetadata(
        account: account,
        tokenAddress: tokenAddress,
        recipientAddress: toAddress,
        amountBaseUnits: amountBaseUnits,
        transactionValueWei: BigInt.one,
      ),
      _erc20BuildMetadata(
        account: account,
        tokenAddress: tokenAddress,
        recipientAddress: toAddress,
        amountBaseUnits: amountBaseUnits,
        selector: 'deadbeef',
      ),
      _erc20BuildMetadata(
        account: account,
        tokenAddress: tokenAddress,
        recipientAddress: toAddress,
        amountBaseUnits: amountBaseUnits,
        transactionRecipientAddress:
            '0x0000000000000000000000000000000000000002',
      ),
      _erc20BuildMetadata(
        account: account,
        tokenAddress: tokenAddress,
        recipientAddress: toAddress,
        amountBaseUnits: amountBaseUnits,
        transactionAmountBaseUnits: amountBaseUnits + BigInt.one,
      ),
    ];

    for (final Map<String, dynamic> metadata in rejectedMetadata) {
      await _expectTreasuryIntentRejected(
        account: account,
        request: request,
        buildMetadata: metadata,
      );
    }
  });

  test(
    'treasury HashKey service rejects ERC20 without token address before API',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final _FakeTreasuryWithdrawSource source = _FakeTreasuryWithdrawSource(
        buildResult: Failure<TreasuryBuildResult>(
          DexFailure('should not build'),
        ),
        submitResult: Failure<TreasurySubmitResult>(
          DexFailure('should not submit'),
        ),
      );
      final DexWithdrawService service = HashKeyTreasuryWithdrawService(
        walletRepository: _FakeWalletMnemonicRepository(
          const MnemonicWalletCredential(_validMnemonic),
        ),
        withdrawSource: source,
      );

      await expectLater(
        service.submit(
          _buildRequest(
            assetId: 'hsk-usdt',
            assetSymbol: 'USDT',
            chainKey: DexAssetChainKeys.hskMainnet,
            fromAddress: account.address,
            toAddress: '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
            amount: Decimal.parse('1.5'),
            amountText: '1.5',
            assetDecimals: 6,
            isNative: false,
          ),
        ),
        throwsA(isA<DexException>()),
      );

      expect(source.buildRequest, isNull);
      expect(source.submitRequest, isNull);
    },
  );

  test('EVM RPC service submits ERC20 transfer transaction', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    final _RpcRecorder recorder = _RpcRecorder(
      responses: <String, Object?>{
        'eth_gasPrice': '0x3b9aca00',
        'eth_call': _encodeUint256(BigInt.from(5000000)),
        'eth_estimateGas': '0xcb20',
        'eth_getBalance': '0x1c6bf52634000',
        'eth_getTransactionCount': '0x0',
        'eth_sendRawTransaction': '0xtokenhash',
        'eth_getTransactionReceipt': <String, Object?>{
          'transactionHash':
              '0x2222222222222222222222222222222222222222222222222222222222222222',
          'transactionIndex': '0x0',
          'blockHash':
              '0x1111111111111111111111111111111111111111111111111111111111111111',
          'blockNumber': '0x1',
          'from': account.address,
          'to': '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029',
          'cumulativeGasUsed': '0xcb20',
          'gasUsed': '0xcb20',
          'status': '0x1',
          'logs': <Object?>[],
        },
      },
    );
    final DexWithdrawService service = EvmRpcWithdrawService(
      walletRepository: _FakeWalletMnemonicRepository(
        const MnemonicWalletCredential(_validMnemonic),
      ),
      httpClient: recorder.client,
      pollInterval: Duration.zero,
    );

    final String txHash = await service.submit(
      _buildRequest(
        assetId: 'hsk-usdt',
        assetSymbol: 'USDT',
        chainKey: DexAssetChainKeys.hskMainnet,
        tokenAddress: '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029',
        fromAddress: account.address,
        toAddress: '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
        amount: Decimal.parse('1.5'),
        amountText: '1.5',
        assetDecimals: 6,
        isNative: false,
      ),
    );

    expect(txHash, '0xtokenhash');
    expect(
      recorder.methods,
      containsAll(<String>[
        'eth_gasPrice',
        'eth_call',
        'eth_estimateGas',
        'eth_getBalance',
        'eth_getTransactionCount',
        'eth_sendRawTransaction',
        'eth_getTransactionReceipt',
      ]),
    );

    final Map<String, dynamic> balanceCall = recorder.requestFor('eth_call');
    final Map<String, dynamic> balancePayload =
        (balanceCall['params'] as List<dynamic>).first as Map<String, dynamic>;
    expect(balancePayload['to'], '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029');
    expect((balancePayload['data'] as String).startsWith('0x70a08231'), isTrue);

    final Map<String, dynamic> gasCall = recorder.requestFor('eth_estimateGas');
    final Map<String, dynamic> gasPayload =
        (gasCall['params'] as List<dynamic>).first as Map<String, dynamic>;
    expect(gasPayload['from'], account.address.toLowerCase());
    expect(gasPayload['to'], '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029');
    final String transferData = gasPayload['data'] as String;
    expect(transferData.startsWith('0xa9059cbb'), isTrue);
    expect(
      transferData,
      contains(
        '000000000000000000000000c882b111a75c0c657fc507c04fbfcd2cc984f071',
      ),
    );
    expect(
      transferData,
      contains(
        '000000000000000000000000000000000000000000000000000000000016e360',
      ),
    );
  });

  test(
    'EVM RPC service rejects ERC20 without token address before RPC',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final _RpcRecorder recorder = _RpcRecorder(
        responses: <String, Object?>{},
      );
      final DexWithdrawService service = EvmRpcWithdrawService(
        walletRepository: _FakeWalletMnemonicRepository(
          const MnemonicWalletCredential(_validMnemonic),
        ),
        httpClient: recorder.client,
        pollInterval: Duration.zero,
      );

      await expectLater(
        service.submit(
          _buildRequest(
            assetId: 'hsk-usdt',
            assetSymbol: 'USDT',
            chainKey: DexAssetChainKeys.hskMainnet,
            fromAddress: account.address,
            toAddress: '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
            amount: Decimal.parse('1.5'),
            amountText: '1.5',
            assetDecimals: 6,
            isNative: false,
          ),
        ),
        throwsA(isA<DexException>()),
      );

      expect(recorder.requests, isEmpty);
    },
  );
}

DexWithdrawRequest _buildRequest({
  required String assetId,
  required String assetSymbol,
  required String chainKey,
  String? tokenAddress,
  required String fromAddress,
  required String toAddress,
  required Decimal amount,
  required String amountText,
  required int assetDecimals,
  bool isNative = true,
  Map<String, dynamic> chainSpecific = const <String, dynamic>{},
}) {
  return DexWithdrawRequest(
    assetId: assetId,
    assetSymbol: assetSymbol,
    chainKey: chainKey,
    tokenAddress: tokenAddress,
    fromAddress: fromAddress,
    toAddress: toAddress,
    amount: amount,
    amountText: amountText,
    assetDecimals: assetDecimals,
    isNative: isNative,
    chainSpecific: chainSpecific,
  );
}

const String _validMnemonic =
    'abandon abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon about';

final class _FakeWalletMnemonicRepository implements WalletMnemonicRepository {
  const _FakeWalletMnemonicRepository(this.credential);

  final WalletCredential? credential;

  @override
  Future<void> clearMnemonic() async {}

  @override
  Future<String?> readMnemonic() async {
    final WalletCredential? data = credential;
    if (data case MnemonicWalletCredential(:final String mnemonic)) {
      return mnemonic;
    }
    return null;
  }

  @override
  Future<WalletCredential?> readWalletCredential() async {
    return credential;
  }

  @override
  Future<void> saveMnemonic(String mnemonic) async {}
}

final class _RecordingWithdrawService implements DexWithdrawService {
  _RecordingWithdrawService({required this.result});

  final String result;
  int callCount = 0;
  DexWithdrawRequest? lastRequest;

  @override
  Future<String> submit(DexWithdrawRequest request) async {
    callCount++;
    lastRequest = request;
    return result;
  }
}

String _encodeUint256(BigInt value) {
  return '0x${value.toRadixString(16).padLeft(64, '0')}';
}

Map<String, dynamic> _nativeBuildMetadata({
  required EvmAccount account,
  required String toAddress,
  required BigInt valueWei,
  String? transactionToAddress,
  BigInt? transactionValueWei,
  String? fromAddress,
  String data = '0x',
  int? chainId,
}) {
  return <String, dynamic>{
    'chain_id': chainId ?? EvmChainRegistry.hskMainnet.chainId,
    'from': fromAddress ?? account.address,
    'to': transactionToAddress ?? toAddress,
    'value_wei': (transactionValueWei ?? valueWei).toString(),
    'data': data,
    'nonce': 1,
    'gas_limit': 21000,
    'gas_price_wei': '1000000000',
  };
}

Map<String, dynamic> _erc20BuildMetadata({
  required EvmAccount account,
  required String tokenAddress,
  required String recipientAddress,
  required BigInt amountBaseUnits,
  String? transactionTokenAddress,
  String? transactionRecipientAddress,
  BigInt? transactionAmountBaseUnits,
  BigInt? transactionValueWei,
  String selector = 'a9059cbb',
  int? chainId,
}) {
  return <String, dynamic>{
    'chain_id': chainId ?? EvmChainRegistry.hskMainnet.chainId,
    'from': account.address,
    'to': transactionTokenAddress ?? tokenAddress,
    'value_wei': (transactionValueWei ?? BigInt.zero).toString(),
    'data': _erc20TransferData(
      recipientAddress: transactionRecipientAddress ?? recipientAddress,
      amountBaseUnits: transactionAmountBaseUnits ?? amountBaseUnits,
      selector: selector,
    ),
    'nonce': 1,
    'gas_limit': 65000,
    'gas_price_wei': '1000000000',
  };
}

String _erc20TransferData({
  required String recipientAddress,
  required BigInt amountBaseUnits,
  required String selector,
}) {
  final String recipient = recipientAddress
      .replaceFirst(RegExp('^0x', caseSensitive: false), '')
      .toLowerCase();
  final String amount = amountBaseUnits.toRadixString(16);
  return '0x$selector${recipient.padLeft(64, '0')}${amount.padLeft(64, '0')}';
}

Future<void> _expectTreasuryIntentRejected({
  required EvmAccount account,
  required DexWithdrawRequest request,
  required Map<String, dynamic> buildMetadata,
  String unsignedTransaction = '0xzz',
}) async {
  final _FakeTreasuryWithdrawSource source = _FakeTreasuryWithdrawSource(
    buildResult: Success<TreasuryBuildResult>(
      TreasuryBuildResult(
        transferId: 'unsafe-transfer',
        status: TreasuryWithdrawalStatus.awaitingSignature,
        unsignedTransaction: unsignedTransaction,
        chain: 'hashkey',
        unsignedTransactionEncoding: 'hex',
        buildMetadata: buildMetadata,
      ),
    ),
    submitResult: Failure<TreasurySubmitResult>(
      DexFailure('should not submit'),
    ),
  );
  final _FakeEvmSerializedTransactionSigner signer =
      _FakeEvmSerializedTransactionSigner(result: '0xunsafe');
  final DexWithdrawService service = HashKeyTreasuryWithdrawService(
    walletRepository: _FakeWalletMnemonicRepository(
      const MnemonicWalletCredential(_validMnemonic),
    ),
    withdrawSource: source,
    transactionSigner: signer,
  );

  await expectLater(service.submit(request), throwsA(isA<DexException>()));

  expect(source.buildRequest?.sourceAddress, account.address);
  expect(signer.unsignedTransaction, isNull);
  expect(source.submitRequest, isNull);
}

final class _RpcRecorder {
  _RpcRecorder({required Map<String, Object?> responses})
    : _responses = responses {
    client = MockClient(_handle);
  }

  final Map<String, Object?> _responses;
  final List<Map<String, dynamic>> requests = <Map<String, dynamic>>[];
  late final http.Client client;

  List<String> get methods {
    return requests
        .map((Map<String, dynamic> request) => request['method'] as String)
        .toList(growable: false);
  }

  Map<String, dynamic> requestFor(String method) {
    return requests.firstWhere(
      (Map<String, dynamic> request) => request['method'] == method,
    );
  }

  Future<http.Response> _handle(http.Request request) async {
    final Map<String, dynamic> body =
        jsonDecode(request.body) as Map<String, dynamic>;
    requests.add(body);
    final String method = body['method'] as String;
    final Object? result = _responses[method];
    return http.Response(
      jsonEncode(<String, Object?>{
        'jsonrpc': '2.0',
        'id': body['id'],
        'result': result,
      }),
      200,
      headers: <String, String>{'content-type': 'application/json'},
    );
  }
}

final class _FakeTreasuryWithdrawSource implements TreasuryWithdrawSource {
  _FakeTreasuryWithdrawSource({
    required this.buildResult,
    required this.submitResult,
  });

  final Result<TreasuryBuildResult> buildResult;
  final Result<TreasurySubmitResult> submitResult;
  TreasuryBuildWithdrawalRequest? buildRequest;
  TreasurySubmitWithdrawalRequest? submitRequest;

  @override
  Future<Result<TreasuryBuildResult>> buildWithdrawal(
    TreasuryBuildWithdrawalRequest request,
  ) async {
    buildRequest = request;
    return buildResult;
  }

  @override
  Future<Result<TreasurySubmitResult>> submitWithdrawal(
    TreasurySubmitWithdrawalRequest request,
  ) async {
    submitRequest = request;
    return submitResult;
  }
}

final class _FakeEvmSerializedTransactionSigner
    implements EvmSerializedTransactionSigner {
  _FakeEvmSerializedTransactionSigner({required this.result});

  final String result;
  EvmAccount? account;
  EvmChainConfig? chain;
  String? serializedTransaction;
  String? encoding;
  Map<String, dynamic>? metadata;
  EvmUnsignedTransaction? unsignedTransaction;

  @override
  Future<String> signSerializedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String serializedTransaction,
    required String encoding,
    Map<String, dynamic>? metadata,
  }) async {
    this.account = account;
    this.chain = chain;
    this.serializedTransaction = serializedTransaction;
    this.encoding = encoding;
    this.metadata = metadata;
    return result;
  }

  @override
  Future<String> signUnsignedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmUnsignedTransaction unsignedTransaction,
    required String encoding,
  }) async {
    this.account = account;
    this.chain = chain;
    this.unsignedTransaction = unsignedTransaction;
    this.encoding = encoding;
    return result;
  }
}
