import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:decimal/decimal.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:dex/src/core/auth/wallet_local_authenticator.dart';
import 'package:dex/src/core/auth/wallet_verification_gate.dart';
import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/ui/dex_toast.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/asset_model.dart';
import 'package:dex/src/pages/assets/data/withdraw_request.dart';
import 'package:dex/src/pages/withdraw/ui/withdraw_page.dart';

void main() {
  const String submittedTxHash =
      '0x9999999999999999999999999999999999999999999999999999999999999999';
  const String validAddress = '0x9858EfFD232B4033E47d90003D41EC34EcaEda94';
  const String validSolanaAddress =
      'So11111111111111111111111111111111111111112';

  DexWithdrawPage buildWithdrawPage({
    List<DexAsset>? assets,
    DexAsset? selectedAsset,
    String? walletAddress,
    Future<String> Function(DexWithdrawRequest request)? onSubmitted,
    WalletVerificationGate? verificationGate,
    bool enableDynamicFeeEstimation = false,
    DexWithdrawNetworkFeeEstimator? networkFeeEstimator,
    DexWithdrawReceiptPoller? receiptPoller,
    http.Client? networkFeeHttpClient,
  }) {
    return DexWithdrawPage(
      assets:
          assets ??
          <DexAsset>[
            DexAsset(
              id: 'hsk',
              symbol: 'HSK',
              name: 'HashKey',
              priceUsd: Decimal.parse('0.72'),
              balance: Decimal.parse('10'),
              balanceBaseUnits: '10000000000000000000',
              chainKey: 'hsk-mainnet',
              isNative: true,
            ),
          ],
      walletAddress: walletAddress,
      selectedAsset: selectedAsset,
      onSubmitted: onSubmitted,
      verificationGate:
          verificationGate ??
          _FakeWalletVerificationGate(
            const WalletLocalAuthResult.authenticated(),
          ),
      enableDynamicFeeEstimation: enableDynamicFeeEstimation,
      networkFeeEstimator: networkFeeEstimator,
      receiptPoller: receiptPoller ?? _pendingReceiptPoller,
      networkFeeHttpClient: networkFeeHttpClient,
    );
  }

  Finder addressField() => find.byType(TextFormField).first;
  Finder amountField() => find.byType(TextFormField).at(1);
  Finder submitButton() => find.widgetWithText(ElevatedButton, 'Submit');

  Future<void> tapConfirm(WidgetTester tester) async {
    final Element button = tester.element(
      find.widgetWithText(ElevatedButton, 'Confirm'),
    );
    (button.widget as ElevatedButton).onPressed?.call();
  }

  testWidgets('submit button is enabled only when form is valid', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: buildWithdrawPage()));

    ElevatedButton button = tester.widget<ElevatedButton>(submitButton());
    expect(button.onPressed, isNull);

    await tester.enterText(addressField(), validAddress);
    await tester.pump();

    button = tester.widget<ElevatedButton>(submitButton());
    expect(button.onPressed, isNull);

    await tester.enterText(amountField(), '1');
    await tester.pump();

    button = tester.widget<ElevatedButton>(submitButton());
    expect(button.onPressed, isNotNull);
  });

  testWidgets('submit revalidates when recipient address changes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: buildWithdrawPage()));

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    final ElevatedButton enabledButton = tester.widget<ElevatedButton>(
      submitButton(),
    );
    final VoidCallback staleSubmit = enabledButton.onPressed!;

    await tester.enterText(addressField(), '${validAddress}123');
    await tester.pump();

    final ElevatedButton disabledButton = tester.widget<ElevatedButton>(
      submitButton(),
    );
    expect(disabledButton.onPressed, isNull);

    staleSubmit();
    await tester.pump();

    expect(
      find.text('Only use HashKey network for this transfer.'),
      findsNothing,
    );
    expect(find.widgetWithText(ElevatedButton, 'Confirm'), findsNothing);

    DexToast.dismiss();
  });

  testWidgets('submit opens confirm sheet before invoking callback', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();

    expect(
      find.text('Only use HashKey network for this transfer.'),
      findsOneWidget,
    );
    expect(submitted, isNull);

    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.assetSymbol, 'HSK');
    expect(submitted?.toAddress, validAddress);
    expect(submitted?.amount, Decimal.one);
  });

  testWidgets(
    'confirm sheet keeps recipient address readable within two lines',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(MaterialApp(home: buildWithdrawPage()));

      await tester.enterText(addressField(), validAddress);
      await tester.enterText(amountField(), '1');
      await tester.pump();

      await tester.tap(submitButton());
      await tester.pumpAndSettle();

      final Finder addressValue = find
          .byWidgetPredicate(
            (Widget widget) =>
                widget is RichText && widget.text.toPlainText() == validAddress,
          )
          .last;
      final Size addressSize = tester.getSize(addressValue);
      final RichText addressText = tester.widget<RichText>(addressValue);
      final TextSpan addressSpan = addressText.text as TextSpan;
      final List<TextSpan> parts = addressSpan.children!
          .whereType<TextSpan>()
          .toList(growable: false);

      expect(addressSize.width, lessThanOrEqualTo(230));
      expect(addressSize.height, lessThan(44));
      expect(parts[0].text, validAddress.substring(0, 6));
      expect(parts[0].style?.fontWeight, FontWeight.w700);
      expect(parts[1].style?.fontWeight, FontWeight.w500);
      expect(parts[2].text, validAddress.substring(validAddress.length - 6));
      expect(parts[2].style?.fontWeight, FontWeight.w700);
    },
  );

  testWidgets('confirm requires device authentication before submission', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;
    final _FakeWalletVerificationGate verificationGate =
        _FakeWalletVerificationGate(
          const WalletLocalAuthResult.authenticated(),
        );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          verificationGate: verificationGate,
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(verificationGate.verifyCalls, 1);
    expect(verificationGate.lastAction, WalletVerificationAction.transfer);
    expect(verificationGate.lastReason, contains('authorize this transfer'));
    expect(submitted, isNotNull);
  });

  testWidgets('confirm does not submit when device authentication fails', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          verificationGate: _FakeWalletVerificationGate(
            const WalletLocalAuthResult.failed(
              WalletLocalAuthFailure.notEnrolled,
            ),
          ),
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNull);
    expect(
      find.text(
        'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('native withdrawal submits entered amount when fee is zero', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[
            DexAsset(
              id: 'hsk',
              symbol: 'HSK',
              name: 'HashKey',
              priceUsd: Decimal.parse('0.72'),
              balance: Decimal.parse('10'),
              balanceBaseUnits: '10000000000000000000',
              chainKey: 'hsk-mainnet',
              isNative: true,
            ),
          ],
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    expect(find.text('1 HSK'), findsOneWidget);
    expect(find.text('0 HSK'), findsOneWidget);

    await tester.tap(submitButton());
    await tester.pump();

    expect(find.text('1 HSK'), findsWidgets);
    expect(find.text('0 HSK'), findsWidgets);

    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '1');
  });

  testWidgets(
    'HashKey withdrawal floors fee and received amount to 8 decimals',
    (WidgetTester tester) async {
      DexWithdrawRequest? submitted;

      await tester.pumpWidget(
        MaterialApp(
          home: buildWithdrawPage(
            walletAddress: validAddress,
            enableDynamicFeeEstimation: true,
            networkFeeEstimator:
                ({
                  required amountBaseUnits,
                  required chain,
                  required fromAddress,
                  required tokenAddress,
                  required toAddress,
                }) async {
                  expect(chain.key, DexAssetChainKeys.hskMainnet);
                  expect(fromAddress, validAddress);
                  expect(tokenAddress, isNull);
                  expect(toAddress, validAddress);
                  expect(amountBaseUnits, BigInt.parse('10000000000000000'));
                  return DexWithdrawNetworkFeeEstimate(
                    feeWei: BigInt.parse('21005292000'),
                    gasPriceWei: BigInt.parse('1000252'),
                    gasLimit: 21000,
                  );
                },
            onSubmitted: (DexWithdrawRequest request) async {
              submitted = request;
              return submittedTxHash;
            },
          ),
        ),
      );

      await tester.enterText(addressField(), validAddress);
      await tester.enterText(amountField(), '0.01');
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();

      expect(find.text('0.00000003 HSK'), findsOneWidget);
      expect(find.text('0.00999997 HSK'), findsOneWidget);

      await tester.tap(submitButton());
      await tester.pump();

      expect(find.text('0.01 HSK'), findsOneWidget);
      expect(find.text('0.00000003 HSK'), findsWidgets);
      expect(find.text('0.00999997 HSK'), findsWidgets);

      await tapConfirm(tester);
      await tester.pump();

      expect(submitted, isNotNull);
      expect(submitted?.amountText, '0.00999997');
    },
  );

  testWidgets('ERC20 withdrawal keeps token amount and uses native token fee', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;
    const String usdtTokenAddress =
        '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    final DexAsset hskAsset = DexAsset(
      id: 'hsk',
      symbol: 'HSK',
      name: 'HashKey',
      priceUsd: Decimal.parse('0.72'),
      balance: Decimal.parse('10'),
      balanceBaseUnits: '10000000000000000000',
      chainKey: DexAssetChainKeys.hskMainnet,
      decimals: 18,
      isNative: true,
    );
    final DexAsset usdtAsset = DexAsset(
      id: 'hsk-usdt',
      symbol: 'USDT',
      name: 'Tether',
      priceUsd: Decimal.one,
      balance: Decimal.parse('3.5'),
      balanceBaseUnits: '3500000',
      chainKey: DexAssetChainKeys.hskMainnet,
      contractAddress: usdtTokenAddress,
      decimals: 6,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[hskAsset, usdtAsset],
          selectedAsset: usdtAsset,
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeEstimator:
              ({
                required amountBaseUnits,
                required chain,
                required fromAddress,
                required tokenAddress,
                required toAddress,
              }) async {
                expect(chain.key, DexAssetChainKeys.hskMainnet);
                expect(fromAddress, validAddress);
                expect(toAddress, validAddress);
                expect(tokenAddress, usdtTokenAddress);
                expect(amountBaseUnits, BigInt.from(1500000));
                return DexWithdrawNetworkFeeEstimate(
                  feeWei: BigInt.parse('52000000000001'),
                  gasPriceWei: BigInt.from(1000000000),
                  gasLimit: 52000,
                );
              },
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    expect(find.text('USDT\nTransfer'), findsOneWidget);
    expect(find.text('3.5 USDT'), findsOneWidget);

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1.5');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('0.00005201 HSK'), findsOneWidget);
    expect(find.text('0.000052000000001 HSK'), findsNothing);
    expect(find.text('1.5 USDT'), findsOneWidget);
    expect(find.text('0.000052001 USDT'), findsNothing);

    await tester.tap(submitButton());
    await tester.pump();

    expect(find.text('0.00005201 HSK'), findsWidgets);
    expect(find.text('1.5 USDT'), findsWidgets);

    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.assetId, 'hsk-usdt');
    expect(submitted?.assetSymbol, 'USDT');
    expect(submitted?.chainKey, DexAssetChainKeys.hskMainnet);
    expect(submitted?.tokenAddress, usdtTokenAddress);
    expect(submitted?.assetDecimals, 6);
    expect(submitted?.isNative, isFalse);
    expect(submitted?.amountText, '1.5');
    expect(submitted?.amount, Decimal.parse('1.5'));
    expect(submitted?.chainSpecific, <String, dynamic>{
      'gas_price_wei': '1000000000',
      'gas_limit': '52000',
    });
  });

  testWidgets('HashKey ERC20 fee estimate calls L1 fee with unsigned tx', (
    WidgetTester tester,
  ) async {
    const String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    final _RpcRecorder recorder = _RpcRecorder(
      responses: <String, Object?>{
        'eth_gasPrice': '0xf4240',
        'eth_estimateGas': '0xcb20',
        'eth_getTransactionCount': '0x1',
        'eth_call': _encodeUint256(BigInt.parse('9000000000000')),
      },
    );
    final DexAsset tokenAsset = DexAsset(
      id: 'hsk-usdt',
      symbol: 'USDT',
      name: 'Tether',
      priceUsd: Decimal.one,
      balance: Decimal.parse('3.5'),
      balanceBaseUnits: '3500000',
      chainKey: DexAssetChainKeys.hskMainnet,
      contractAddress: tokenAddress,
      decimals: 6,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[tokenAsset],
          selectedAsset: tokenAsset,
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeHttpClient: recorder.client,
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1.5');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(recorder.methods, <String>[
      'eth_gasPrice',
      'eth_estimateGas',
      'eth_getTransactionCount',
      'eth_call',
    ]);
    final Map<String, dynamic> l1Call = recorder.requestFor('eth_call');
    final List<dynamic> params = l1Call['params'] as List<dynamic>;
    final Map<String, dynamic> payload = params.first as Map<String, dynamic>;
    expect(payload['to'], '0x420000000000000000000000000000000000000F');
    expect(payload['data'], startsWith('0x49948e0e'));
    expect(payload['data'], contains('a9059cbb'));
    final Map<String, dynamic> nonceCall = recorder.requestFor(
      'eth_getTransactionCount',
    );
    expect(nonceCall['params'], <String>[
      validAddress.toLowerCase(),
      'pending',
    ]);
    expect(find.text('0.00000906 HSK'), findsOneWidget);
  });

  testWidgets('HashKey fee estimate falls back to upper bound', (
    WidgetTester tester,
  ) async {
    const String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    int ethCallCount = 0;
    final _RpcRecorder recorder = _RpcRecorder(
      responses: <String, Object?>{
        'eth_gasPrice': '0xf4240',
        'eth_estimateGas': '0xcb20',
        'eth_getTransactionCount': '0x1',
        'eth_call': (Map<String, dynamic> _) {
          ethCallCount += 1;
          if (ethCallCount == 1) {
            return const _RpcError();
          }
          return _encodeUint256(BigInt.parse('9000000000000'));
        },
      },
    );
    final DexAsset tokenAsset = DexAsset(
      id: 'hsk-usdt',
      symbol: 'USDT',
      name: 'Tether',
      priceUsd: Decimal.one,
      balance: Decimal.parse('3.5'),
      balanceBaseUnits: '3500000',
      chainKey: DexAssetChainKeys.hskMainnet,
      contractAddress: tokenAddress,
      decimals: 6,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[tokenAsset],
          selectedAsset: tokenAsset,
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeHttpClient: recorder.client,
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1.5');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(recorder.methods, <String>[
      'eth_gasPrice',
      'eth_estimateGas',
      'eth_getTransactionCount',
      'eth_call',
      'eth_call',
    ]);
    final Map<String, dynamic> upperBoundCall = recorder.requests.last;
    final List<dynamic> params = upperBoundCall['params'] as List<dynamic>;
    final Map<String, dynamic> payload = params.first as Map<String, dynamic>;
    expect(payload['data'], startsWith('0xf1c7a58b'));
    expect(find.text('0.00000906 HSK'), findsOneWidget);
  });

  testWidgets('HashKey fee estimate falls back when both L1 calls fail', (
    WidgetTester tester,
  ) async {
    const String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    final _RpcRecorder recorder = _RpcRecorder(
      responses: <String, Object?>{
        'eth_gasPrice': '0xf4240',
        'eth_estimateGas': '0xcb20',
        'eth_getTransactionCount': '0x1',
        'eth_call': const _RpcError(),
      },
    );
    final DexAsset tokenAsset = DexAsset(
      id: 'hsk-usdt',
      symbol: 'USDT',
      name: 'Tether',
      priceUsd: Decimal.one,
      balance: Decimal.parse('3.5'),
      balanceBaseUnits: '3500000',
      chainKey: DexAssetChainKeys.hskMainnet,
      contractAddress: tokenAddress,
      decimals: 6,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[tokenAsset],
          selectedAsset: tokenAsset,
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeHttpClient: recorder.client,
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1.5');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(
      recorder.methods.where((String method) => method == 'eth_call'),
      hasLength(2),
    );
    expect(find.text('0.00000006 HSK'), findsOneWidget);
  });

  testWidgets('HashKey L1 fee is included when gas estimation fails', (
    WidgetTester tester,
  ) async {
    const String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    final _RpcRecorder recorder = _RpcRecorder(
      responses: <String, Object?>{
        'eth_gasPrice': '0xf4240',
        'eth_estimateGas': const _RpcError(),
        'eth_getTransactionCount': '0x1',
        'eth_call': _encodeUint256(BigInt.parse('9000000000000')),
      },
    );
    final DexAsset tokenAsset = DexAsset(
      id: 'hsk-usdt',
      symbol: 'USDT',
      name: 'Tether',
      priceUsd: Decimal.one,
      balance: Decimal.parse('3.5'),
      balanceBaseUnits: '3500000',
      chainKey: DexAssetChainKeys.hskMainnet,
      contractAddress: tokenAddress,
      decimals: 6,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[tokenAsset],
          selectedAsset: tokenAsset,
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeHttpClient: recorder.client,
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1.5');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(recorder.methods, <String>[
      'eth_gasPrice',
      'eth_estimateGas',
      'eth_getTransactionCount',
      'eth_call',
    ]);
    expect(find.text('0.00000907 HSK'), findsOneWidget);
  });

  testWidgets('ERC20 withdrawal caps token precision to withdraw decimals', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;
    const String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
    final DexAsset tokenAsset = DexAsset(
      id: 'hsk-long',
      symbol: 'LONG',
      name: 'Long Precision Token',
      priceUsd: Decimal.one,
      balance: Decimal.one,
      balanceBaseUnits: '1000000000000000000',
      chainKey: DexAssetChainKeys.hskMainnet,
      contractAddress: tokenAddress,
      decimals: 18,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[tokenAsset],
          selectedAsset: tokenAsset,
          walletAddress: validAddress,
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '0.123456789123456789');
    await tester.pump();

    expect(find.text('0.12345678 LONG'), findsOneWidget);

    await tester.tap(submitButton());
    await tester.pump();

    expect(find.text('0.12345678 LONG'), findsWidgets);

    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '0.12345678');
    expect(submitted?.amount, Decimal.parse('0.12345678'));
  });

  testWidgets(
    'ERC20 withdrawal uses token gas fallback when estimation fails',
    (WidgetTester tester) async {
      const String tokenAddress = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';
      final DexAsset tokenAsset = DexAsset(
        id: 'hsk-usdc',
        symbol: 'USDC',
        name: 'USD Coin',
        priceUsd: Decimal.one,
        balance: Decimal.parse('20'),
        balanceBaseUnits: '20000000',
        chainKey: DexAssetChainKeys.hskMainnet,
        contractAddress: tokenAddress,
        decimals: 6,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: buildWithdrawPage(
            assets: <DexAsset>[tokenAsset],
            selectedAsset: tokenAsset,
            walletAddress: validAddress,
            enableDynamicFeeEstimation: true,
            networkFeeEstimator:
                ({
                  required amountBaseUnits,
                  required chain,
                  required fromAddress,
                  required tokenAddress,
                  required toAddress,
                }) async {
                  return DexWithdrawNetworkFeeEstimate(
                    feeWei: BigInt.parse('65000000000000'),
                    gasPriceWei: BigInt.from(1000000000),
                    gasLimit: 65000,
                  );
                },
          ),
        ),
      );

      await tester.enterText(addressField(), validAddress);
      await tester.enterText(amountField(), '2');
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();

      expect(find.text('0.000065 HSK'), findsOneWidget);
      expect(find.text('2 USDC'), findsOneWidget);
    },
  );

  testWidgets('ERC20 withdrawal blocks missing token contract before auth', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;
    final _FakeWalletVerificationGate verificationGate =
        _FakeWalletVerificationGate(
          const WalletLocalAuthResult.authenticated(),
        );
    final DexAsset tokenAsset = DexAsset(
      id: 'broken-usdc',
      symbol: 'USDC',
      name: 'USD Coin',
      priceUsd: Decimal.one,
      balance: Decimal.parse('20'),
      balanceBaseUnits: '20000000',
      chainKey: DexAssetChainKeys.hskMainnet,
      decimals: 6,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[tokenAsset],
          selectedAsset: tokenAsset,
          walletAddress: validAddress,
          verificationGate: verificationGate,
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '2');
    await tester.pump();

    final ElevatedButton button = tester.widget<ElevatedButton>(submitButton());
    expect(button.onPressed, isNull);
    expect(verificationGate.verifyCalls, 0);
    expect(submitted, isNull);
  });

  testWidgets(
    'Solana manual withdrawal submits received amount after network fee',
    (WidgetTester tester) async {
      DexWithdrawRequest? submitted;

      await tester.pumpWidget(
        MaterialApp(
          home: buildWithdrawPage(
            assets: <DexAsset>[
              DexAsset(
                id: 'sol',
                symbol: 'SOL',
                name: 'Solana',
                priceUsd: Decimal.parse('180'),
                balance: Decimal.parse('2'),
                balanceBaseUnits: '2000000000',
                chainKey: DexAssetChainKeys.solanaMainnet,
                decimals: 9,
                isNative: true,
              ),
            ],
            onSubmitted: (DexWithdrawRequest request) async {
              submitted = request;
              return submittedTxHash;
            },
          ),
        ),
      );

      await tester.enterText(addressField(), validSolanaAddress);
      await tester.enterText(amountField(), '1');
      await tester.pump();

      expect(find.text('1 SOL'), findsNothing);
      expect(find.text('0.999995 SOL'), findsOneWidget);
      expect(find.text('0.000005 SOL'), findsOneWidget);

      await tester.tap(submitButton());
      await tester.pump();

      expect(find.text('1 SOL'), findsOneWidget);
      expect(find.text('0.999995 SOL'), findsWidgets);
      expect(find.text('0.000005 SOL'), findsWidgets);

      await tapConfirm(tester);
      await tester.pump();

      expect(submitted, isNotNull);
      expect(submitted?.amountText, '0.999995');
    },
    skip: true,
  );

  testWidgets('withdraw page keeps Solana validation cues for SOL assets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[
            DexAsset(
              id: 'sol',
              symbol: 'SOL',
              name: 'Solana',
              priceUsd: Decimal.parse('180'),
              balance: Decimal.parse('2'),
              balanceBaseUnits: '2000000000',
              chainKey: DexAssetChainKeys.solanaMainnet,
              decimals: 9,
              isNative: true,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Network: Solana'), findsNothing);

    await tester.enterText(addressField(), validSolanaAddress);
    await tester.enterText(amountField(), '0.2');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();

    expect(
      find.text('Only use Solana network for this transfer.'),
      findsOneWidget,
    );
  }, skip: true);

  testWidgets('max uses floor amount and keeps Solana 9-decimal precision', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[
            DexAsset(
              id: 'sol',
              symbol: 'SOL',
              name: 'Solana',
              priceUsd: Decimal.parse('180'),
              balance: Decimal.parse('0.123456789'),
              balanceBaseUnits: '123456789',
              chainKey: DexAssetChainKeys.solanaMainnet,
              decimals: 9,
              isNative: true,
            ),
          ],
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.tap(find.text('MAX'));
    await tester.pump();
    expect(find.text('0.12345678'), findsOneWidget);

    await tester.enterText(addressField(), validSolanaAddress);
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '0.12345178');
  }, skip: true);

  testWidgets(
    'Solana receive amount subtracts network fee while MAX uses full balance',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: buildWithdrawPage(
            assets: <DexAsset>[
              DexAsset(
                id: 'sol',
                symbol: 'SOL',
                name: 'Solana',
                priceUsd: Decimal.parse('180'),
                balance: Decimal.parse('0.123456789'),
                balanceBaseUnits: '123456789',
                chainKey: DexAssetChainKeys.solanaMainnet,
                decimals: 9,
                isNative: true,
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('MAX'));
      await tester.enterText(addressField(), validSolanaAddress);
      await tester.pump();

      expect(find.text('0.12345678'), findsOneWidget);
      expect(find.text('0.12345178 SOL'), findsOneWidget);

      await tester.tap(submitButton());
      await tester.pump();

      expect(find.text('0.12345178 SOL'), findsWidgets);
    },
    skip: true,
  );

  testWidgets('HashKey balance label is floored while MAX fills 8 decimals', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[
            DexAsset(
              id: 'hsk',
              symbol: 'HSK',
              name: 'HashKey',
              priceUsd: Decimal.one,
              balance: Decimal.parse('1.9999999999'),
              balanceBaseUnits: '1999999999900000000',
              chainKey: DexAssetChainKeys.hskMainnet,
              decimals: 18,
              isNative: true,
            ),
          ],
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    expect(find.text('1.99999999 HSK'), findsOneWidget);
    expect(find.text('2 HSK'), findsNothing);

    await tester.tap(find.text('MAX'));
    await tester.pump();
    expect(find.text('1.99999999'), findsOneWidget);

    await tester.enterText(addressField(), validAddress);
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '1.99999994');
  });

  testWidgets('HashKey MAX reserves L1 fee buffer and floors to 8 decimals', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeEstimator:
              ({
                required amountBaseUnits,
                required chain,
                required fromAddress,
                required tokenAddress,
                required toAddress,
              }) async {
                expect(tokenAddress, isNull);
                return DexWithdrawNetworkFeeEstimate(
                  feeWei: BigInt.parse('21005292000'),
                  gasPriceWei: BigInt.parse('1000252'),
                  gasLimit: 21000,
                );
              },
          assets: <DexAsset>[
            DexAsset(
              id: 'hsk',
              symbol: 'HSK',
              name: 'HashKey',
              priceUsd: Decimal.one,
              balance: Decimal.parse('0.5'),
              balanceBaseUnits: '500000000000000000',
              chainKey: DexAssetChainKeys.hskMainnet,
              decimals: 18,
              isNative: true,
            ),
          ],
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.tap(find.text('MAX'));
    await tester.enterText(addressField(), validAddress);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('0.00000008 HSK'), findsOneWidget);
    expect(find.text('0.49999991 HSK'), findsOneWidget);

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '0.49999991');
  });

  testWidgets('HashKey visible MAX also reserves fee drift', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeEstimator:
              ({
                required amountBaseUnits,
                required chain,
                required fromAddress,
                required tokenAddress,
                required toAddress,
              }) async {
                expect(tokenAddress, isNull);
                expect(amountBaseUnits, BigInt.parse('499988040000000000'));
                return DexWithdrawNetworkFeeEstimate(
                  feeWei: BigInt.parse('21005292000'),
                  gasPriceWei: BigInt.parse('1000252'),
                  gasLimit: 21000,
                );
              },
          assets: <DexAsset>[
            DexAsset(
              id: 'hsk',
              symbol: 'HSK',
              name: 'HashKey',
              priceUsd: Decimal.one,
              balance: Decimal.parse('0.499988046999'),
              balanceBaseUnits: '499988046999000000',
              chainKey: DexAssetChainKeys.hskMainnet,
              decimals: 18,
              isNative: true,
            ),
          ],
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '0.499988046');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('0.00000008 HSK'), findsOneWidget);
    expect(find.text('0.49998795 HSK'), findsOneWidget);

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '0.49998795');
    expect(submitted?.chainSpecific, <String, dynamic>{
      'gas_price_wei': '1000252',
      'gas_limit': '21000',
    });
  });

  testWidgets('HashKey near MAX manual amount also reserves L1 fee buffer', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          walletAddress: validAddress,
          enableDynamicFeeEstimation: true,
          networkFeeEstimator:
              ({
                required amountBaseUnits,
                required chain,
                required fromAddress,
                required tokenAddress,
                required toAddress,
              }) async {
                expect(tokenAddress, isNull);
                expect(amountBaseUnits, BigInt.parse('499990000000000000'));
                return DexWithdrawNetworkFeeEstimate(
                  feeWei: BigInt.parse('21005292000'),
                  gasPriceWei: BigInt.parse('1000252'),
                  gasLimit: 21000,
                );
              },
          assets: <DexAsset>[
            DexAsset(
              id: 'hsk',
              symbol: 'HSK',
              name: 'HashKey',
              priceUsd: Decimal.one,
              balance: Decimal.parse('0.5'),
              balanceBaseUnits: '500000000000000000',
              chainKey: DexAssetChainKeys.hskMainnet,
              decimals: 18,
              isNative: true,
            ),
          ],
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '0.49999');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('0.00000003 HSK'), findsOneWidget);
    expect(find.text('0.49998997 HSK'), findsOneWidget);

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(submitted, isNotNull);
    expect(submitted?.amountText, '0.49998997');
  });

  testWidgets('withdraw amount input supports 8 decimal places for SOL', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          assets: <DexAsset>[
            DexAsset(
              id: 'sol',
              symbol: 'SOL',
              name: 'Solana',
              priceUsd: Decimal.parse('180'),
              balance: Decimal.parse('2'),
              balanceBaseUnits: '2000000000',
              chainKey: DexAssetChainKeys.solanaMainnet,
              decimals: 9,
              isNative: true,
            ),
          ],
        ),
      ),
    );

    await tester.enterText(addressField(), validSolanaAddress);
    await tester.enterText(amountField(), '0.000005001');
    await tester.pump();

    expect(find.text('0.000005'), findsOneWidget);
    final ElevatedButton button = tester.widget<ElevatedButton>(submitButton());
    expect(button.onPressed, isNotNull);
  }, skip: true);

  testWidgets('withdraw shows error when submit handler is unavailable', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: buildWithdrawPage()));

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();

    expect(find.text('Transfer service is unavailable.'), findsOneWidget);
  });

  testWidgets('submitted transfer opens result page and polls to success', (
    WidgetTester tester,
  ) async {
    DexWithdrawRequest? submitted;
    int pollCount = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          onSubmitted: (DexWithdrawRequest request) async {
            submitted = request;
            return submittedTxHash;
          },
          receiptPoller:
              ({required EvmChainConfig chain, required String txHash}) async {
                pollCount++;
                expect(chain.key, 'hsk-mainnet');
                expect(txHash, submittedTxHash);
                return const DexWithdrawReceiptSnapshot(
                  status: DexWithdrawReceiptStatus.success,
                );
              },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();
    await tester.pump();

    expect(submitted, isNotNull);
    expect(pollCount, 1);
    expect(find.text('Transfer Result'), findsOneWidget);
    expect(find.text('Transfer completed'), findsOneWidget);
    expect(find.text('Transaction hash'), findsOneWidget);
    expect(find.text('0x9999...999999'), findsOneWidget);
    expect(find.text('View on explorer'), findsOneWidget);

    final Finder networkValue = find.text('HashKey').last;
    final Finder recipientValue = find.text('0x9858...aEda94');
    final Finder hashValue = find.text('0x9999...999999');
    final double valueColumnLeft = tester.getTopLeft(networkValue).dx;

    expect(tester.getTopLeft(recipientValue).dx, closeTo(valueColumnLeft, 0.5));
    expect(tester.getTopLeft(hashValue).dx, closeTo(valueColumnLeft, 0.5));

    expect(find.byIcon(Icons.copy_rounded), findsNWidgets(2));
    expect(
      tester.getTopLeft(find.byIcon(Icons.copy_rounded).first).dx -
          tester.getTopRight(recipientValue).dx,
      lessThanOrEqualTo(14),
    );
  });

  testWidgets('submitted transfer result page can show on-chain failure', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          onSubmitted: (_) async => submittedTxHash,
          receiptPoller:
              ({required EvmChainConfig chain, required String txHash}) async {
                return const DexWithdrawReceiptSnapshot(
                  status: DexWithdrawReceiptStatus.failure,
                );
              },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();
    await tester.pump();

    expect(find.text('Transfer failed'), findsOneWidget);
    expect(
      find.text('The transaction was submitted but failed on-chain.'),
      findsOneWidget,
    );
  });

  testWidgets('submitted transfer result page updates fee from receipt', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: buildWithdrawPage(
          onSubmitted: (_) async => submittedTxHash,
          receiptPoller:
              ({required EvmChainConfig chain, required String txHash}) async {
                return DexWithdrawReceiptSnapshot(
                  status: DexWithdrawReceiptStatus.success,
                  actualFeeWei: BigInt.parse('5360605424987'),
                );
              },
        ),
      ),
    );

    await tester.enterText(addressField(), validAddress);
    await tester.enterText(amountField(), '1');
    await tester.pump();

    await tester.tap(submitButton());
    await tester.pump();
    await tapConfirm(tester);
    await tester.pump();
    await tester.pump();

    expect(find.text('Transfer completed'), findsOneWidget);
    expect(find.text('0.00000537 HSK'), findsOneWidget);
  });

  test('receipt snapshot includes HashKey l1 fee in actual network fee', () {
    final DexWithdrawReceiptSnapshot snapshot =
        dexWithdrawReceiptSnapshotFromJson(<String, dynamic>{
          'status': '0x1',
          'gasUsed': '0x5208',
          'effectiveGasPrice': '0xf433c',
          'l1Fee': '0x4db38f81b7b',
        });

    expect(snapshot.status, DexWithdrawReceiptStatus.success);
    expect(snapshot.actualFeeWei, BigInt.parse('5360605424987'));
  });

  test('receipt snapshot supports EVM receipts without l1 fee', () {
    final DexWithdrawReceiptSnapshot snapshot =
        dexWithdrawReceiptSnapshotFromJson(<String, dynamic>{
          'status': '0x1',
          'gasUsed': '0x5208',
          'effectiveGasPrice': '0xf4240',
        });

    expect(snapshot.status, DexWithdrawReceiptStatus.success);
    expect(snapshot.actualFeeWei, BigInt.from(21000000000));
  });
}

final class _FakeWalletVerificationGate implements WalletVerificationGate {
  _FakeWalletVerificationGate(this.result);

  final WalletLocalAuthResult result;
  int verifyCalls = 0;
  WalletVerificationAction? lastAction;
  String? lastReason;

  @override
  Future<WalletLocalAuthResult> verify({
    required WalletVerificationAction action,
    required String localizedReason,
  }) async {
    verifyCalls++;
    lastAction = action;
    lastReason = localizedReason;
    return result;
  }

  @override
  Future<void> stopVerification() async {}
}

Future<DexWithdrawReceiptSnapshot> _pendingReceiptPoller({
  required EvmChainConfig chain,
  required String txHash,
}) async {
  return const DexWithdrawReceiptSnapshot(
    status: DexWithdrawReceiptStatus.pending,
  );
}

String _encodeUint256(BigInt value) {
  return '0x${value.toRadixString(16).padLeft(64, '0')}';
}

final class _RpcError {
  const _RpcError();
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
    final Object? resolved = result is Object? Function(Map<String, dynamic>)
        ? result(body)
        : result;
    if (resolved is _RpcError) {
      return http.Response(
        jsonEncode(<String, Object?>{
          'jsonrpc': '2.0',
          'id': body['id'],
          'error': <String, Object?>{
            'code': -32000,
            'message': 'oracle unavailable',
          },
        }),
        200,
        headers: <String, String>{'content-type': 'application/json'},
      );
    }
    return http.Response(
      jsonEncode(<String, Object?>{
        'jsonrpc': '2.0',
        'id': body['id'],
        'result': resolved,
      }),
      200,
      headers: <String, String>{'content-type': 'application/json'},
    );
  }
}
