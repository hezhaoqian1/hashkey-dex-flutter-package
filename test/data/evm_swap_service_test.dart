import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/evm/evm_account.dart';
import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/errors/dex_exception.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/core/storage/wallet_mnemonic_repository.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/swap/data/evm_swap_api.dart';
import 'package:dex/src/pages/swap/data/evm_swap_service.dart';
import 'package:dex/src/pages/swap/data/evm_swap_signer.dart';
import 'package:dex/src/pages/swap/data/evm_token_allowance_gateway.dart';

void main() {
  test('LocalWalletEvmSwapService runs quote build sign submit flow', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    final _FakeQuoteSource quoteSource = _FakeQuoteSource(
      result: const Success<EvmSwapQuote>(_quote),
    );
    final _FakeBuildSource buildSource = _FakeBuildSource(
      results: const <Result<EvmSwapBuildResult>>[
        Success<EvmSwapBuildResult>(_build),
      ],
    );
    final _FakeSubmitSource submitSource = _FakeSubmitSource(
      result: const Success<EvmSwapSubmitResult>(_submission),
    );
    final _FakeSigner signer = _FakeSigner(
      result: const EvmSignedSwapTransaction(
        signedTransaction: '0xf86c',
        txHash: '0xsubmit-hash',
      ),
    );
    final _FakeAllowanceGateway allowanceGateway = _FakeAllowanceGateway(
      result: const <String>[],
    );
    final _RecordingSwapIntentValidator intentValidator =
        _RecordingSwapIntentValidator();
    final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
      walletRepository: const _FakeWalletMnemonicRepository(
        MnemonicWalletCredential(_validMnemonic),
      ),
      quoteSource: quoteSource,
      buildSource: buildSource,
      submitSource: submitSource,
      transactionSigner: signer,
      allowanceGateway: allowanceGateway,
      intentValidator: intentValidator,
      enabled: true,
    );

    final EvmSwapExecutionResult result = await service.executeSwap(
      EvmSwapExecutionRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        wallet: account.address,
        inputMint: _inputMint,
        outputMint: _outputMint,
        amount: '1000000000000000000',
        slippageBps: 100,
      ),
    );

    expect(result.quote, _quote);
    expect(result.build, _build);
    expect(result.signedTransaction.txHash, '0xsubmit-hash');
    expect(result.submission, _submission);
    expect(result.approvalTransactionHashes, isEmpty);
    expect(quoteSource.request?.wallet, account.address);
    expect(quoteSource.request?.chainKey, DexAssetChainKeys.hskMainnet);
    expect(buildSource.request?.userPublicKey, account.address);
    expect(buildSource.request?.aggregatorPayload, _quote.aggregatorPayload);
    expect(buildSource.request?.chainSpecific, _quote.chainSpecific);
    expect(buildSource.requests, hasLength(1));
    expect(allowanceGateway.tokenAddress, _inputMint);
    expect(
      allowanceGateway.spenderAddress,
      '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    );
    expect(
      allowanceGateway.requiredAmount,
      BigInt.parse('1000000000000000000'),
    );
    expect(intentValidator.callCount, 1);
    expect(intentValidator.builds, <EvmSwapBuildResult>[_build]);
    expect(signer.account?.address, account.address);
    expect(signer.chain?.chainId, EvmChainRegistry.hskMainnet.chainId);
    expect(signer.payload, _build.evmPayload);
    expect(submitSource.request?.signedTransaction, '0xf86c');
    expect(submitSource.request?.txHash, '0xsubmit-hash');
    expect(submitSource.request?.chainSpecific, <String, dynamic>{
      'chainId': 177,
      'inputMint': _inputMint,
      'amountIn': '1000000000000000000',
      'gasLimit': '74300',
    });
  });

  test('LocalWalletEvmSwapService is disabled by default', () async {
    final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
      walletRepository: const _FakeWalletMnemonicRepository(
        MnemonicWalletCredential(_validMnemonic),
      ),
      quoteSource: _FakeQuoteSource(
        result: const Success<EvmSwapQuote>(_quote),
      ),
      buildSource: _FakeBuildSource(
        results: const <Result<EvmSwapBuildResult>>[
          Success<EvmSwapBuildResult>(_build),
        ],
      ),
      submitSource: _FakeSubmitSource(
        result: const Success<EvmSwapSubmitResult>(_submission),
      ),
      transactionSigner: _FakeSigner(
        result: const EvmSignedSwapTransaction(
          signedTransaction: '0xf86c',
          txHash: '0xsubmit-hash',
        ),
      ),
      allowanceGateway: _FakeAllowanceGateway(result: const <String>[]),
    );

    await expectLater(
      () => service.executeSwap(
        const EvmSwapExecutionRequest(
          chainKey: DexAssetChainKeys.hskMainnet,
          wallet: '',
          inputMint: _inputMint,
          outputMint: _outputMint,
          amount: '1000000000000000000',
          slippageBps: 100,
        ),
      ),
      throwsA(
        isA<DexException>().having(
          (DexException error) => error.message,
          'message',
          'Swap is currently disabled.',
        ),
      ),
    );
  });

  test('LocalWalletEvmSwapService default validator fails closed', () async {
    final _FakeQuoteSource quoteSource = _FakeQuoteSource(
      result: const Success<EvmSwapQuote>(_quote),
    );
    final _FakeBuildSource buildSource = _FakeBuildSource(
      results: const <Result<EvmSwapBuildResult>>[
        Success<EvmSwapBuildResult>(_build),
      ],
    );
    final _FakeSigner signer = _FakeSigner(
      result: const EvmSignedSwapTransaction(
        signedTransaction: '0xf86c',
        txHash: '0xsubmit-hash',
      ),
    );
    final _FakeAllowanceGateway allowanceGateway = _FakeAllowanceGateway(
      result: const <String>[],
    );
    final _FakeSubmitSource submitSource = _FakeSubmitSource(
      result: const Success<EvmSwapSubmitResult>(_submission),
    );
    final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
      walletRepository: const _FakeWalletMnemonicRepository(
        MnemonicWalletCredential(_validMnemonic),
      ),
      quoteSource: quoteSource,
      buildSource: buildSource,
      submitSource: submitSource,
      transactionSigner: signer,
      allowanceGateway: allowanceGateway,
      enabled: true,
    );

    await expectLater(
      () => service.executeSwap(
        const EvmSwapExecutionRequest(
          chainKey: DexAssetChainKeys.hskMainnet,
          wallet: '',
          inputMint: _inputMint,
          outputMint: _outputMint,
          amount: '1000000000000000000',
          slippageBps: 100,
        ),
      ),
      throwsA(
        isA<DexException>().having(
          (DexException error) => error.message,
          'message',
          'Swap transaction method is not supported by local validation.',
        ),
      ),
    );

    expect(quoteSource.requests, hasLength(1));
    expect(buildSource.requests, hasLength(1));
    expect(allowanceGateway.callCount, 0);
    expect(signer.payload, isNull);
    expect(submitSource.request, isNull);
  });

  test(
    'LocalWalletEvmSwapService approves ERC-20 inputs before swap',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final _FakeBuildSource buildSource = _FakeBuildSource(
        results: const <Result<EvmSwapBuildResult>>[
          Success<EvmSwapBuildResult>(_build),
          Success<EvmSwapBuildResult>(_refreshedBuild),
        ],
      );
      final _FakeAllowanceGateway allowanceGateway = _FakeAllowanceGateway(
        result: const <String>['0xapprove-hash'],
      );
      final _FakeSigner signer = _FakeSigner(
        result: const EvmSignedSwapTransaction(
          signedTransaction: '0xf86c',
          txHash: '0xsubmit-hash',
        ),
      );
      final _FakeQuoteSource quoteSource = _FakeQuoteSource.sequence(
        const <Result<EvmSwapQuote>>[
          Success<EvmSwapQuote>(_quote),
          Success<EvmSwapQuote>(_refreshedQuote),
        ],
      );
      final _FakeSubmitSource submitSource = _FakeSubmitSource(
        result: const Success<EvmSwapSubmitResult>(_submission),
      );
      final _RecordingSwapIntentValidator intentValidator =
          _RecordingSwapIntentValidator();
      final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
        walletRepository: const _FakeWalletMnemonicRepository(
          MnemonicWalletCredential(_validMnemonic),
        ),
        quoteSource: quoteSource,
        buildSource: buildSource,
        submitSource: submitSource,
        transactionSigner: signer,
        allowanceGateway: allowanceGateway,
        intentValidator: intentValidator,
        enabled: true,
      );

      final EvmSwapExecutionResult result = await service.executeSwap(
        EvmSwapExecutionRequest(
          chainKey: DexAssetChainKeys.hskMainnet,
          wallet: account.address,
          inputMint: _inputMint,
          outputMint: _outputMint,
          amount: '1000000000000000000',
          slippageBps: 100,
        ),
      );

      expect(result.approvalTransactionHashes, <String>['0xapprove-hash']);
      expect(result.quote, _refreshedQuote);
      expect(result.build, _refreshedBuild);
      expect(quoteSource.requests, hasLength(2));
      expect(buildSource.requests, hasLength(2));
      expect(intentValidator.callCount, 2);
      expect(intentValidator.builds, <EvmSwapBuildResult>[
        _build,
        _refreshedBuild,
      ]);
      expect(signer.payload, _refreshedBuild.evmPayload);
      expect(submitSource.request?.chainSpecific, <String, dynamic>{
        'chainId': 177,
        'inputMint': _inputMint,
        'amountIn': '1000000000000000000',
        'quoteVersion': 'refreshed',
        'gasLimit': '74400',
      });
    },
  );

  test(
    'LocalWalletEvmSwapService re-approves when refreshed route changes spender',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final _FakeQuoteSource quoteSource =
          _FakeQuoteSource.sequence(const <Result<EvmSwapQuote>>[
            Success<EvmSwapQuote>(_quote),
            Success<EvmSwapQuote>(_refreshedQuote),
            Success<EvmSwapQuote>(_refreshedQuote),
          ]);
      final _FakeBuildSource buildSource = _FakeBuildSource(
        results: const <Result<EvmSwapBuildResult>>[
          Success<EvmSwapBuildResult>(_build),
          Success<EvmSwapBuildResult>(_changedSpenderBuild),
          Success<EvmSwapBuildResult>(_changedSpenderBuild),
        ],
      );
      final _FakeAllowanceGateway allowanceGateway =
          _FakeAllowanceGateway.sequence(const <List<String>>[
            <String>['0xapprove-a'],
            <String>['0xapprove-b'],
          ]);
      final _FakeSigner signer = _FakeSigner(
        result: const EvmSignedSwapTransaction(
          signedTransaction: '0xf86c',
          txHash: '0xsubmit-hash',
        ),
      );
      final _RecordingSwapIntentValidator intentValidator =
          _RecordingSwapIntentValidator();
      final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
        walletRepository: const _FakeWalletMnemonicRepository(
          MnemonicWalletCredential(_validMnemonic),
        ),
        quoteSource: quoteSource,
        buildSource: buildSource,
        submitSource: _FakeSubmitSource(
          result: const Success<EvmSwapSubmitResult>(_submission),
        ),
        transactionSigner: signer,
        allowanceGateway: allowanceGateway,
        intentValidator: intentValidator,
        enabled: true,
      );

      final EvmSwapExecutionResult result = await service.executeSwap(
        EvmSwapExecutionRequest(
          chainKey: DexAssetChainKeys.hskMainnet,
          wallet: account.address,
          inputMint: _inputMint,
          outputMint: _outputMint,
          amount: '1000000000000000000',
          slippageBps: 100,
        ),
      );

      expect(result.approvalTransactionHashes, <String>[
        '0xapprove-a',
        '0xapprove-b',
      ]);
      expect(quoteSource.requests, hasLength(3));
      expect(buildSource.requests, hasLength(3));
      expect(allowanceGateway.callCount, 2);
      expect(allowanceGateway.spenderAddresses, <String>[
        '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
        '0x1111111111111111111111111111111111111111',
      ]);
      expect(intentValidator.callCount, 3);
      expect(signer.payload, _changedSpenderBuild.evmPayload);
    },
  );

  test('LocalWalletEvmSwapService skips approval for native HSK', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    final _FakeBuildSource buildSource = _FakeBuildSource(
      results: const <Result<EvmSwapBuildResult>>[
        Success<EvmSwapBuildResult>(_nativeBuild),
      ],
    );
    final _FakeAllowanceGateway allowanceGateway = _FakeAllowanceGateway(
      result: const <String>[],
    );
    final _RecordingSwapIntentValidator intentValidator =
        _RecordingSwapIntentValidator();
    final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
      walletRepository: const _FakeWalletMnemonicRepository(
        MnemonicWalletCredential(_validMnemonic),
      ),
      quoteSource: _FakeQuoteSource(
        result: const Success<EvmSwapQuote>(_nativeQuote),
      ),
      buildSource: buildSource,
      submitSource: _FakeSubmitSource(
        result: const Success<EvmSwapSubmitResult>(_submission),
      ),
      transactionSigner: _FakeSigner(
        result: const EvmSignedSwapTransaction(
          signedTransaction: '0xf86c',
          txHash: '0xsubmit-hash',
        ),
      ),
      allowanceGateway: allowanceGateway,
      intentValidator: intentValidator,
      enabled: true,
    );

    final EvmSwapExecutionResult result = await service.executeSwap(
      EvmSwapExecutionRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        wallet: account.address,
        inputMint: 'hsk',
        outputMint: _outputMint,
        amount: '1000000000000000000',
        slippageBps: 100,
      ),
    );

    expect(result.approvalTransactionHashes, isEmpty);
    expect(allowanceGateway.callCount, 0);
    expect(buildSource.requests, hasLength(1));
    expect(intentValidator.callCount, 1);
  });

  test(
    'LocalWalletEvmSwapService skips approval when native HSK maps to WHSK',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final _FakeBuildSource buildSource = _FakeBuildSource(
        results: const <Result<EvmSwapBuildResult>>[
          Success<EvmSwapBuildResult>(_nativeHexValueBuild),
        ],
      );
      final _FakeAllowanceGateway allowanceGateway = _FakeAllowanceGateway(
        result: const <String>[],
      );
      final _RecordingSwapIntentValidator intentValidator =
          _RecordingSwapIntentValidator();
      final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
        walletRepository: const _FakeWalletMnemonicRepository(
          MnemonicWalletCredential(_validMnemonic),
        ),
        quoteSource: _FakeQuoteSource(
          result: const Success<EvmSwapQuote>(_nativeWrappedQuote),
        ),
        buildSource: buildSource,
        submitSource: _FakeSubmitSource(
          result: const Success<EvmSwapSubmitResult>(_submission),
        ),
        transactionSigner: _FakeSigner(
          result: const EvmSignedSwapTransaction(
            signedTransaction: '0xf86c',
            txHash: '0xsubmit-hash',
          ),
        ),
        allowanceGateway: allowanceGateway,
        intentValidator: intentValidator,
        enabled: true,
      );

      final EvmSwapExecutionResult result = await service.executeSwap(
        EvmSwapExecutionRequest(
          chainKey: DexAssetChainKeys.hskMainnet,
          wallet: account.address,
          inputMint: 'hsk',
          outputMint: _outputMint,
          amount: '1000000000000000000',
          slippageBps: 100,
        ),
      );

      expect(result.approvalTransactionHashes, isEmpty);
      expect(allowanceGateway.callCount, 0);
      expect(buildSource.requests, hasLength(1));
      expect(intentValidator.callCount, 1);
    },
  );

  test(
    'LocalWalletEvmSwapService stops before approval when validation rejects',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final _FakeQuoteSource quoteSource = _FakeQuoteSource(
        result: const Success<EvmSwapQuote>(_quote),
      );
      final _FakeBuildSource buildSource = _FakeBuildSource(
        results: const <Result<EvmSwapBuildResult>>[
          Success<EvmSwapBuildResult>(_build),
        ],
      );
      final _FakeAllowanceGateway allowanceGateway = _FakeAllowanceGateway(
        result: const <String>['0xapprove-hash'],
      );
      final _FakeSigner signer = _FakeSigner(
        result: const EvmSignedSwapTransaction(
          signedTransaction: '0xf86c',
          txHash: '0xsubmit-hash',
        ),
      );
      final _FakeSubmitSource submitSource = _FakeSubmitSource(
        result: const Success<EvmSwapSubmitResult>(_submission),
      );
      final _RecordingSwapIntentValidator intentValidator =
          _RecordingSwapIntentValidator(rejectAtCall: 1);
      final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
        walletRepository: const _FakeWalletMnemonicRepository(
          MnemonicWalletCredential(_validMnemonic),
        ),
        quoteSource: quoteSource,
        buildSource: buildSource,
        submitSource: submitSource,
        transactionSigner: signer,
        allowanceGateway: allowanceGateway,
        intentValidator: intentValidator,
        enabled: true,
      );

      await expectLater(
        () => service.executeSwap(
          EvmSwapExecutionRequest(
            chainKey: DexAssetChainKeys.hskMainnet,
            wallet: account.address,
            inputMint: _inputMint,
            outputMint: _outputMint,
            amount: '1000000000000000000',
            slippageBps: 100,
          ),
        ),
        throwsA(
          isA<DexException>().having(
            (DexException error) => error.message,
            'message',
            'Unsafe swap build.',
          ),
        ),
      );

      expect(intentValidator.callCount, 1);
      expect(allowanceGateway.callCount, 0);
      expect(signer.payload, isNull);
      expect(submitSource.request, isNull);
    },
  );

  test('LocalWalletEvmSwapService rejects selected wallet mismatch', () async {
    final LocalWalletEvmSwapService service = LocalWalletEvmSwapService(
      walletRepository: const _FakeWalletMnemonicRepository(
        MnemonicWalletCredential(_validMnemonic),
      ),
      quoteSource: _FakeQuoteSource(
        result: const Success<EvmSwapQuote>(_quote),
      ),
      buildSource: _FakeBuildSource(
        results: const <Result<EvmSwapBuildResult>>[
          Success<EvmSwapBuildResult>(_build),
        ],
      ),
      submitSource: _FakeSubmitSource(
        result: const Success<EvmSwapSubmitResult>(_submission),
      ),
      transactionSigner: _FakeSigner(
        result: const EvmSignedSwapTransaction(
          signedTransaction: '0xf86c',
          txHash: '0xsubmit-hash',
        ),
      ),
      allowanceGateway: _FakeAllowanceGateway(result: const <String>[]),
      intentValidator: _RecordingSwapIntentValidator(),
      enabled: true,
    );

    await expectLater(
      () => service.executeSwap(
        const EvmSwapExecutionRequest(
          chainKey: DexAssetChainKeys.hskMainnet,
          wallet: '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
          inputMint: _inputMint,
          outputMint: _outputMint,
          amount: '1000000000000000000',
          slippageBps: 100,
        ),
      ),
      throwsA(isA<DexException>()),
    );
  });
}

const String _validMnemonic =
    'abandon abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon about';
const String _inputMint = '0xB210D2120d57b758EE163cFfb43e73728c471Cf1';
const String _outputMint = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';

const EvmSwapQuote _quote = EvmSwapQuote(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  quote: EvmSwapQuoteSummary(
    inAmount: '1000000000000000000',
    outAmount: '162468',
    slippageBps: 100,
  ),
  aggregatorPayload: <String, dynamic>{'aggregator': 'hashkey'},
  chainSpecific: <String, dynamic>{
    'chainId': 177,
    'inputMint': _inputMint,
    'amountIn': '1000000000000000000',
  },
);

const EvmSwapQuote _refreshedQuote = EvmSwapQuote(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  quote: EvmSwapQuoteSummary(
    inAmount: '1000000000000000000',
    outAmount: '162000',
    slippageBps: 100,
  ),
  aggregatorPayload: <String, dynamic>{'aggregator': 'hashkey'},
  chainSpecific: <String, dynamic>{
    'chainId': 177,
    'inputMint': _inputMint,
    'amountIn': '1000000000000000000',
    'quoteVersion': 'refreshed',
  },
);

const EvmSwapBuildResult _build = EvmSwapBuildResult(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  evmPayload: EvmSwapPayload(
    to: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    data: '0x414bf389',
    value: '0',
    spender: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    gasLimit: '74300',
    gasPriceWei: '1000252',
    nonce: '14',
    chainId: '177',
  ),
  aggregatorPayload: <String, dynamic>{'router': '0xrouter'},
  chainSpecific: <String, dynamic>{'chainId': 177, 'gasLimit': '74300'},
);

const EvmSwapBuildResult _refreshedBuild = EvmSwapBuildResult(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  evmPayload: EvmSwapPayload(
    to: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    data: '0x414bf389',
    value: '0',
    spender: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    gasLimit: '74400',
    gasPriceWei: '1000252',
    nonce: '15',
    chainId: '177',
  ),
  aggregatorPayload: <String, dynamic>{'router': '0xrouter'},
  chainSpecific: <String, dynamic>{'chainId': 177, 'gasLimit': '74400'},
);

const EvmSwapBuildResult _changedSpenderBuild = EvmSwapBuildResult(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  evmPayload: EvmSwapPayload(
    to: '0x1111111111111111111111111111111111111111',
    data: '0x414bf389',
    value: '0',
    spender: '0x1111111111111111111111111111111111111111',
    gasLimit: '74400',
    gasPriceWei: '1000252',
    nonce: '15',
    chainId: '177',
  ),
  aggregatorPayload: <String, dynamic>{'router': '0xrouter2'},
  chainSpecific: <String, dynamic>{'chainId': 177, 'gasLimit': '74400'},
);

const EvmSwapQuote _nativeQuote = EvmSwapQuote(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  quote: EvmSwapQuoteSummary(
    inAmount: '1000000000000000000',
    outAmount: '162468',
    slippageBps: 100,
  ),
  aggregatorPayload: <String, dynamic>{'aggregator': 'hashkey'},
  chainSpecific: <String, dynamic>{
    'chainId': 177,
    'inputMint': 'hsk',
    'amountIn': '1000000000000000000',
  },
);

const EvmSwapQuote _nativeWrappedQuote = EvmSwapQuote(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  quote: EvmSwapQuoteSummary(
    inAmount: '1000000000000000000',
    outAmount: '162468',
    slippageBps: 100,
  ),
  aggregatorPayload: <String, dynamic>{'aggregator': 'hashkey'},
  chainSpecific: <String, dynamic>{
    'chainId': 177,
    'inputMint': _inputMint,
    'amountIn': '1000000000000000000',
  },
);

const EvmSwapBuildResult _nativeBuild = EvmSwapBuildResult(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  evmPayload: EvmSwapPayload(
    to: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    data: '0x414bf389',
    value: '1000000000000000000',
    gasLimit: '74300',
    gasPriceWei: '1000252',
    nonce: '14',
    chainId: '177',
  ),
  aggregatorPayload: <String, dynamic>{'router': '0xrouter'},
  chainSpecific: <String, dynamic>{'chainId': 177, 'gasLimit': '74300'},
);

const EvmSwapBuildResult _nativeHexValueBuild = EvmSwapBuildResult(
  chainId: 'hashkey',
  aggregator: 'AGGREGATOR_HASHKEY',
  evmPayload: EvmSwapPayload(
    to: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    data: '0x414bf389',
    value: '0xde0b6b3a7640000',
    gasLimit: '74300',
    gasPriceWei: '1000252',
    nonce: '14',
    chainId: '177',
  ),
  aggregatorPayload: <String, dynamic>{'router': '0xrouter'},
  chainSpecific: <String, dynamic>{'chainId': 177, 'gasLimit': '74300'},
);

const EvmSwapSubmitResult _submission = EvmSwapSubmitResult(
  txHash: '0xsubmit-hash',
  chainId: 'hashkey',
  status: EvmSwapTransactionStatus.broadcasted,
);

final class _RecordingSwapIntentValidator implements EvmSwapIntentValidator {
  _RecordingSwapIntentValidator({this.rejectAtCall});

  final int? rejectAtCall;
  int callCount = 0;
  final List<EvmSwapExecutionRequest> requests = <EvmSwapExecutionRequest>[];
  final List<EvmAccount> accounts = <EvmAccount>[];
  final List<EvmChainConfig> chains = <EvmChainConfig>[];
  final List<EvmSwapQuote> quotes = <EvmSwapQuote>[];
  final List<EvmSwapBuildResult> builds = <EvmSwapBuildResult>[];

  @override
  Future<void> validateSwapBuild({
    required EvmSwapExecutionRequest request,
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  }) async {
    callCount++;
    requests.add(request);
    accounts.add(account);
    chains.add(chain);
    quotes.add(quote);
    builds.add(build);
    if (rejectAtCall == callCount) {
      throw const DexException('Unsafe swap build.');
    }
  }
}

final class _FakeQuoteSource implements EvmSwapQuoteSource {
  _FakeQuoteSource({required Result<EvmSwapQuote> result})
    : results = <Result<EvmSwapQuote>>[result];

  _FakeQuoteSource.sequence(this.results);

  final List<Result<EvmSwapQuote>> results;
  final List<EvmSwapQuoteRequest> requests = <EvmSwapQuoteRequest>[];

  EvmSwapQuoteRequest? get request => requests.isEmpty ? null : requests.last;

  @override
  Future<Result<EvmSwapQuote>> fetchQuote(EvmSwapQuoteRequest request) async {
    requests.add(request);
    final int index = requests.length - 1;
    if (index >= results.length) {
      return results.last;
    }
    return results[index];
  }
}

final class _FakeBuildSource implements EvmSwapBuildSource {
  _FakeBuildSource({required this.results});

  final List<Result<EvmSwapBuildResult>> results;
  final List<EvmSwapBuildRequest> requests = <EvmSwapBuildRequest>[];

  EvmSwapBuildRequest? get request => requests.isEmpty ? null : requests.last;

  @override
  Future<Result<EvmSwapBuildResult>> buildSwapTransaction(
    EvmSwapBuildRequest request,
  ) async {
    requests.add(request);
    final int index = requests.length - 1;
    if (index >= results.length) {
      return results.last;
    }
    return results[index];
  }
}

final class _FakeSubmitSource implements EvmSwapSubmitSource {
  _FakeSubmitSource({required this.result});

  final Result<EvmSwapSubmitResult> result;
  EvmSwapSubmitRequest? request;

  @override
  Future<Result<EvmSwapSubmitResult>> submitSwap(
    EvmSwapSubmitRequest request,
  ) async {
    this.request = request;
    return result;
  }
}

final class _FakeSigner implements EvmSwapTransactionSigner {
  _FakeSigner({required this.result});

  final EvmSignedSwapTransaction result;
  EvmAccount? account;
  EvmChainConfig? chain;
  EvmSwapPayload? payload;

  @override
  Future<EvmSignedSwapTransaction> signSwapTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapPayload payload,
  }) async {
    this.account = account;
    this.chain = chain;
    this.payload = payload;
    return result;
  }
}

final class _FakeAllowanceGateway implements EvmTokenAllowanceGateway {
  _FakeAllowanceGateway({required List<String> result})
    : results = <List<String>>[result];

  _FakeAllowanceGateway.sequence(this.results);

  final List<List<String>> results;
  int callCount = 0;
  EvmAccount? account;
  EvmChainConfig? chain;
  String? tokenAddress;
  String? spenderAddress;
  BigInt? requiredAmount;
  final List<String> spenderAddresses = <String>[];

  @override
  Future<List<String>> ensureAllowance({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String tokenAddress,
    required String spenderAddress,
    required BigInt requiredAmount,
  }) async {
    callCount++;
    this.account = account;
    this.chain = chain;
    this.tokenAddress = tokenAddress;
    this.spenderAddress = spenderAddress;
    this.requiredAmount = requiredAmount;
    spenderAddresses.add(spenderAddress);
    final int index = callCount - 1;
    if (index >= results.length) {
      return results.last;
    }
    return results[index];
  }
}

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
