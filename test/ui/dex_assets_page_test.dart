import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/auth/dex_auth_lifecycle.dart';
import 'package:dex/src/core/auth/wallet_local_authenticator.dart';
import 'package:dex/src/core/auth/wallet_verification_gate.dart';
import 'package:dex/src/pages/assets/ui/dex_assets_page.dart';
import 'package:dex/src/core/di/dex_runtime.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/asset_model.dart';
import 'package:dex/src/pages/assets/data/asset_repository.dart';
import 'package:dex/src/pages/assets/state/dex_assets_providers.dart';
import 'package:dex/src/theme/dex_theme.dart';

const ValueKey<String> _agreementCheckboxKey = ValueKey<String>(
  'wallet_agreement_checkbox',
);
const ValueKey<String> _agreementCheckedKey = ValueKey<String>(
  'agreement_checked',
);
const ValueKey<String> _agreementUncheckedKey = ValueKey<String>(
  'agreement_unchecked',
);

Future<void> _acceptWalletAgreement(WidgetTester tester) async {
  expect(find.byKey(_agreementUncheckedKey), findsOneWidget);
  await tester.tap(find.byKey(_agreementCheckboxKey));
  await tester.pumpAndSettle();
  expect(find.byKey(_agreementCheckedKey), findsOneWidget);
}

Future<void> _enterValidMnemonic(WidgetTester tester) async {
  final Finder textFields = find.byType(TextField);
  final List<Element> elements = textFields.evaluate().toList(growable: false);
  final List<String> words = <String>[
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'abandon',
    'about',
  ];
  for (int i = 0; i < elements.length; i++) {
    final Finder field = find.byWidget(elements[i].widget);
    await tester.enterText(field, words[i]);
  }
}

String _walletTotalText(WidgetTester tester) {
  final Iterable<RichText> richTexts = tester.widgetList<RichText>(
    find.byType(RichText),
  );
  return richTexts
      .map((RichText widget) => widget.text.toPlainText())
      .firstWhere((String text) => text.endsWith(' USD'));
}

void main() {
  setUp(DexAuthLifecycleController.instance.reset);
  tearDown(DexAuthLifecycleController.instance.reset);

  testWidgets('DexAssetsPage renders wallet overview', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: const DexAssetsPage(showWalletActions: false),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Self-Custodial Wallet'), findsOneWidget);
    expect(find.text('Deposit'), findsOneWidget);
    expect(find.text('Transfer'), findsOneWidget);
    expect(find.text('HSK'), findsWidgets);
    expect(find.text('SOL'), findsNothing);
    expect(find.byIcon(Icons.menu), findsNothing);
  });

  testWidgets('DexAssetsPage top bar keeps wallet label after login', (
    WidgetTester tester,
  ) async {
    const String evmAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: const DexAssetsPage(
          loadOnInit: false,
          showWalletActions: false,
          evmWalletAddress: evmAddress,
        ),
      ),
    );

    await tester.pump();

    expect(find.text('Wallet'), findsWidgets);
    expect(find.text('0xC882...F071'), findsNothing);
  });

  testWidgets('DexAssetsPage opens wallet settings page', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: const DexAssetsPage(showWalletActions: false),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.settings_outlined).first);
    await tester.pumpAndSettle();

    expect(find.text('Wallet Settings'), findsOneWidget);
    expect(find.text('Export Recovery Phrase'), findsOneWidget);
  });

  testWidgets('DexAssetsPage import sheet provides 12 mnemonic inputs', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: const DexAssetsPage(showWalletActions: true),
      ),
    );

    await tester.pumpAndSettle();
    await _acceptWalletAgreement(tester);
    await tester.tap(find.text('Import Wallet'));
    await tester.pumpAndSettle();

    expect(find.text('Mnemonic (12 words)'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(12));
    expect(find.text('1.'), findsOneWidget);
    expect(find.text('12.'), findsOneWidget);
  });

  testWidgets('DexAssetsPage wallet onboarding requires agreement before entry', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: const DexAssetsPage(showWalletActions: true),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.menu), findsNothing);

    await tester.tap(find.text('Create Wallet'));
    await tester.pumpAndSettle();

    expect(find.text('Recovery Phrase'), findsNothing);
    expect(
      find.text(
        'Please read and agree to the User Agreement and Privacy Policy first.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('DexAssetsPage agreement links open without toggling checkbox', (
    WidgetTester tester,
  ) async {
    int userAgreementOpenCount = 0;
    int privacyPolicyOpenCount = 0;

    DexRuntime.reset();

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: DexAssetsPage(
          showWalletActions: true,
          onOpenUserAgreement: () {
            userAgreementOpenCount += 1;
          },
          onOpenPrivacyPolicy: () {
            privacyPolicyOpenCount += 1;
          },
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byKey(_agreementUncheckedKey), findsOneWidget);

    await tester.tap(find.text('User Agreement'));
    await tester.pumpAndSettle();

    expect(userAgreementOpenCount, 1);
    expect(privacyPolicyOpenCount, 0);
    expect(find.byKey(_agreementUncheckedKey), findsOneWidget);

    await tester.tap(find.text('Privacy Policy'));
    await tester.pumpAndSettle();

    expect(userAgreementOpenCount, 1);
    expect(privacyPolicyOpenCount, 1);
    expect(find.byKey(_agreementUncheckedKey), findsOneWidget);
  });

  testWidgets(
    'DexAssetsPage opens customer support sheet from wallet top bar',
    (WidgetTester tester) async {
      DexRuntime.reset();

      await tester.pumpWidget(
        MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(showWalletActions: false),
        ),
      );

      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Contact Support').first);
      await tester.pumpAndSettle();

      expect(find.byType(Tooltip), findsNothing);
      expect(find.text('Contact Support'), findsOneWidget);
      expect(find.text('dex@hashkey.com'), findsOneWidget);
      expect(find.text('Copy Email'), findsOneWidget);
    },
  );

  testWidgets('DexAssetsPage import sheet submits valid mnemonic', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();
    bool imported = false;
    final _FakeWalletVerificationGate verificationGate =
        _FakeWalletVerificationGate(
          const WalletLocalAuthResult.authenticated(),
        );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          walletVerificationGateProvider.overrideWithValue(verificationGate),
        ],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: DexAssetsPage(
            showWalletActions: true,
            wrapWithScope: false,
            onMnemonicConfirmed: (String mnemonic) async {
              imported =
                  mnemonic ==
                  'abandon abandon abandon abandon abandon abandon '
                      'abandon abandon abandon abandon abandon about';
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await _acceptWalletAgreement(tester);
    await tester.tap(find.text('Import Wallet'));
    await tester.pumpAndSettle();

    await _enterValidMnemonic(tester);

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(verificationGate.verifyCalls, 1);
    expect(verificationGate.lastAction, WalletVerificationAction.importWallet);
    expect(imported, isTrue);
  });

  testWidgets('DexAssetsPage import sheet blocks save when verification fails', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();
    bool imported = false;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          walletVerificationGateProvider.overrideWithValue(
            _FakeWalletVerificationGate(
              const WalletLocalAuthResult.failed(
                WalletLocalAuthFailure.notEnrolled,
              ),
            ),
          ),
        ],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: DexAssetsPage(
            showWalletActions: true,
            wrapWithScope: false,
            onMnemonicConfirmed: (_) async {
              imported = true;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await _acceptWalletAgreement(tester);
    await tester.tap(find.text('Import Wallet'));
    await tester.pumpAndSettle();
    await _enterValidMnemonic(tester);

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(imported, isFalse);
    expect(
      find.text(
        'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.',
      ),
      findsOneWidget,
    );
  });

  testWidgets(
    'DexAssetsPage create wallet uses random partial verification step',
    (WidgetTester tester) async {
      DexRuntime.reset();

      await tester.pumpWidget(
        MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(showWalletActions: true),
        ),
      );

      await tester.pumpAndSettle();
      await _acceptWalletAgreement(tester);
      await tester.tap(find.text('Create Wallet'));
      await tester.pumpAndSettle();

      expect(find.text('Recovery Phrase'), findsOneWidget);
      expect(find.text('Copy'), findsNothing);
      await tester.ensureVisible(find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Verify Recovery Phrase'), findsOneWidget);
      expect(
        find.textContaining('To continue, enter the words at positions'),
        findsOneWidget,
      );
      expect(find.byType(TextField), findsNWidgets(3));
    },
  );

  testWidgets(
    'DexAssetsPage create wallet confirm saves mnemonic after verification',
    (WidgetTester tester) async {
      DexRuntime.reset();
      String? savedMnemonic;
      final _FakeWalletVerificationGate verificationGate =
          _FakeWalletVerificationGate(
            const WalletLocalAuthResult.authenticated(),
          );
      const String expectedMnemonic =
          'abandon abandon abandon abandon abandon abandon '
          'abandon abandon abandon abandon abandon about';
      final List<String> words = expectedMnemonic.split(' ');

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            walletVerificationGateProvider.overrideWithValue(verificationGate),
          ],
          child: MaterialApp(
            theme: DexTheme.light(),
            home: DexAssetsPage(
              showWalletActions: true,
              wrapWithScope: false,
              mnemonicGenerator: () => expectedMnemonic,
              onMnemonicConfirmed: (String mnemonic) async {
                savedMnemonic = mnemonic;
              },
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      await _acceptWalletAgreement(tester);
      await tester.tap(find.text('Create Wallet'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      final Finder promptFinder = find.textContaining(
        'To continue, enter the words at positions',
      );
      final Text prompt = tester.widget<Text>(promptFinder);
      final String promptText = prompt.data ?? '';
      final Iterable<RegExpMatch> matches = RegExp(
        r'#(\d+)',
      ).allMatches(promptText);
      final List<int> indexes = matches
          .map((RegExpMatch match) => int.parse(match.group(1)!))
          .toList(growable: false);
      expect(indexes.length, 3);

      final Finder verifyFields = find.byType(TextField);
      final List<Element> verifyElements = verifyFields.evaluate().toList(
        growable: false,
      );
      expect(verifyElements.length, 3);
      for (int i = 0; i < verifyElements.length; i++) {
        final Finder field = find.byWidget(verifyElements[i].widget);
        await tester.enterText(field, words[indexes[i] - 1]);
      }

      await tester.ensureVisible(find.text('Confirm'));
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();

      expect(verificationGate.verifyCalls, 1);
      expect(
        verificationGate.lastAction,
        WalletVerificationAction.createWallet,
      );
      expect(savedMnemonic, expectedMnemonic);
      expect(find.text('Verify Recovery Phrase'), findsNothing);
    },
  );

  testWidgets('DexAssetsPage create wallet blocks save when verification fails', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();
    bool saved = false;
    const String expectedMnemonic =
        'abandon abandon abandon abandon abandon abandon '
        'abandon abandon abandon abandon abandon about';
    final List<String> words = expectedMnemonic.split(' ');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          walletVerificationGateProvider.overrideWithValue(
            _FakeWalletVerificationGate(
              const WalletLocalAuthResult.failed(
                WalletLocalAuthFailure.notEnrolled,
              ),
            ),
          ),
        ],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: DexAssetsPage(
            showWalletActions: true,
            wrapWithScope: false,
            mnemonicGenerator: () => expectedMnemonic,
            onMnemonicConfirmed: (_) async {
              saved = true;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await _acceptWalletAgreement(tester);
    await tester.tap(find.text('Create Wallet'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    final Text prompt = tester.widget<Text>(
      find.textContaining('To continue, enter the words at positions'),
    );
    final Iterable<RegExpMatch> matches = RegExp(
      r'#(\d+)',
    ).allMatches(prompt.data ?? '');
    final List<int> indexes = matches
        .map((RegExpMatch match) => int.parse(match.group(1)!))
        .toList(growable: false);
    final List<Element> verifyElements = find
        .byType(TextField)
        .evaluate()
        .toList(growable: false);
    for (int i = 0; i < verifyElements.length; i++) {
      await tester.enterText(
        find.byWidget(verifyElements[i].widget),
        words[indexes[i] - 1],
      );
    }

    await tester.ensureVisible(find.text('Confirm'));
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect(saved, isFalse);
    expect(
      find.text(
        'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.',
      ),
      findsWidgets,
    );
  });

  testWidgets(
    'DexAssetsPage create wallet confirm blocks incorrect verification words',
    (WidgetTester tester) async {
      DexRuntime.reset();
      bool saved = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: DexTheme.light(),
          home: DexAssetsPage(
            showWalletActions: true,
            onMnemonicConfirmed: (_) async {
              saved = true;
            },
          ),
        ),
      );

      await tester.pumpAndSettle();
      await _acceptWalletAgreement(tester);
      await tester.tap(find.text('Create Wallet'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      final Finder verifyFields = find.byType(TextField);
      final List<Element> verifyElements = verifyFields.evaluate().toList(
        growable: false,
      );
      expect(verifyElements.length, 3);
      for (final Element element in verifyElements) {
        await tester.enterText(find.byWidget(element.widget), 'invalidword');
      }

      await tester.ensureVisible(find.text('Confirm'));
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();

      expect(saved, isFalse);
      final TextField firstField = tester.widget<TextField>(
        find.byType(TextField).first,
      );
      expect(firstField.decoration?.fillColor, const Color(0xFFFFF2F2));
      expect(find.textContaining('is incorrect'), findsWidgets);
      expect(find.text('Verify Recovery Phrase'), findsOneWidget);
    },
  );

  testWidgets('DexAssetsPage bottom nav dapp tab is tappable', (
    WidgetTester tester,
  ) async {
    DexRuntime.reset();
    bool openedSearch = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: DexAssetsPage(
          showWalletActions: false,
          onOpenSearch: () {
            openedSearch = true;
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    final BottomNavigationBar bottomNavigationBar = tester
        .widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
    expect(
      bottomNavigationBar.items.map((item) => item.label),
      orderedEquals(<String>['Wallet', 'DApp']),
    );
    expect(bottomNavigationBar.currentIndex, 0);

    final Finder homeTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('DApp'),
    );
    await tester.tap(homeTab);
    await tester.pump();

    expect(openedSearch, isTrue);
  });

  testWidgets('DexAssetsPage hides SOL tab and loads HSK by default', (
    WidgetTester tester,
  ) async {
    final _CountingRepository repository = _CountingRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(repository.callsForChain(DexAssetChainKeys.hskMainnet), 1);
    expect(repository.callsForChain(DexAssetChainKeys.solanaMainnet), 0);
    expect(find.text('USDC'), findsOneWidget);
    expect(find.text('SOL'), findsNothing);
    expect(find.text('Solana'), findsNothing);
  });

  testWidgets('DexAssetsPage refreshes only the visible chain', (
    WidgetTester tester,
  ) async {
    final _CountingRepository repository = _CountingRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(repository.callsForChain(DexAssetChainKeys.hskMainnet), 1);
    expect(repository.callsForChain(DexAssetChainKeys.solanaMainnet), 0);
  });

  testWidgets('DexAssetsPage deposit sheet defaults to HSK address', (
    WidgetTester tester,
  ) async {
    const String evmAddress = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';

    await tester.pumpWidget(
      MaterialApp(
        theme: DexTheme.light(),
        home: const DexAssetsPage(
          loadOnInit: false,
          showWalletActions: false,
          evmWalletAddress: evmAddress,
        ),
      ),
    );

    await tester.pump();
    await tester.tap(find.text('Deposit'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      find.text('Only send assets on HashKey network to this address.'),
      findsOneWidget,
    );
    expect(find.text(evmAddress), findsOneWidget);

    final ElevatedButton copyButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Copy Address'),
    );
    expect(copyButton.onPressed, isNotNull);
  });

  testWidgets('DexAssetsPage opens transfer page for tapped ERC20 asset', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk',
            symbol: 'HSK',
            name: 'HashKey',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.parse('0.8'),
            balance: Decimal.fromInt(2),
            balanceBaseUnits: '2000000000000000000',
            isNative: true,
          ),
          DexAsset(
            id: 'hsk-usdt',
            symbol: 'USDT',
            name: 'Tether',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.parse('12.5'),
            balanceBaseUnits: '12500000',
            contractAddress: '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029',
            decimals: 6,
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
            evmWalletAddress: '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.text('USDT'));
    await tester.pumpAndSettle();

    expect(find.text('USDT\nTransfer'), findsOneWidget);
    expect(find.text('12.5 USDT'), findsOneWidget);
  });

  testWidgets(
    'DexAssetsPage uses Material pull to refresh on Android',
    (WidgetTester tester) async {
      DexRuntime.reset();

      await tester.pumpWidget(
        MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(showWalletActions: false),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(RefreshIndicator), findsOneWidget);
      final CustomScrollView scrollView = tester.widget<CustomScrollView>(
        find.byType(CustomScrollView).first,
      );
      expect(scrollView.physics, isA<AlwaysScrollableScrollPhysics>());
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.android,
    }),
  );

  testWidgets(
    'DexAssetsPage uses Cupertino pull to refresh on iOS',
    (WidgetTester tester) async {
      DexRuntime.reset();

      await tester.pumpWidget(
        MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(showWalletActions: false),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(RefreshIndicator), findsNothing);
      final CustomScrollView scrollView = tester.widget<CustomScrollView>(
        find.byType(CustomScrollView).first,
      );
      expect(scrollView.physics, isA<BouncingScrollPhysics>());
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.iOS}),
  );

  testWidgets(
    'DexAssetsPage pauses auto refresh while auth recovery is in progress',
    (WidgetTester tester) async {
      final _CountingRepository repository = _CountingRepository();
      DexAuthLifecycleController.instance.markAuthenticated();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
          child: MaterialApp(
            theme: DexTheme.light(),
            home: const DexAssetsPage(
              showWalletActions: false,
              wrapWithScope: false,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(repository.callsForChain(DexAssetChainKeys.hskMainnet), 1);

      DexAuthLifecycleController.instance.markRefreshing();
      await tester.pump();
      await tester.pump(const Duration(seconds: 31));
      expect(repository.callsForChain(DexAssetChainKeys.hskMainnet), 1);

      DexAuthLifecycleController.instance.markAuthenticated();
      await tester.pump();
      await tester.pump(const Duration(seconds: 31));
      expect(repository.callsForChain(DexAssetChainKeys.hskMainnet), 2);
    },
  );

  testWidgets(
    'DexAssetsPage initial asset load stays in silent loading state',
    (WidgetTester tester) async {
      final _PendingInitialAssetsRepository repository =
          _PendingInitialAssetsRepository();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
          child: MaterialApp(
            theme: DexTheme.light(),
            home: const DexAssetsPage(
              showWalletActions: false,
              wrapWithScope: false,
            ),
          ),
        ),
      );

      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Loading assets...'), findsOneWidget);

      repository.complete();
      await tester.pumpAndSettle();

      expect(find.text('USDC'), findsOneWidget);
    },
  );

  testWidgets(
    'DexAssetsPage pull to refresh keeps current assets visible while refreshing',
    (WidgetTester tester) async {
      final _RefreshHoldingRepository repository = _RefreshHoldingRepository(
        initialAssets: <DexAsset>[
          DexAsset(
            id: 'hsk-usdc',
            symbol: 'USDC',
            name: 'USD Coin',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.fromInt(5),
            balanceBaseUnits: '5',
          ),
        ],
        refreshedAssets: <DexAsset>[
          DexAsset(
            id: 'hsk-usdt',
            symbol: 'USDT',
            name: 'Tether',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.parse('0.0001'),
            balance: Decimal.fromInt(10),
            balanceBaseUnits: '10',
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
          child: MaterialApp(
            theme: DexTheme.light(),
            home: const DexAssetsPage(
              showWalletActions: false,
              wrapWithScope: false,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('USDC'), findsOneWidget);

      final RefreshIndicator indicator = tester.widget<RefreshIndicator>(
        find.byType(RefreshIndicator),
      );
      final Future<void> refreshFuture = indicator.onRefresh();
      await tester.pump();

      expect(repository.isRefreshPending, isTrue);
      expect(find.text('USDC'), findsOneWidget);

      repository.completeRefresh();
      await refreshFuture;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('USDC'), findsNothing);
      expect(find.text('USDT'), findsOneWidget);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.android,
    }),
  );

  testWidgets('DexAssetsPage keeps cached HSK assets while refreshing', (
    WidgetTester tester,
  ) async {
    final _ChainSwitchHoldingRepository repository =
        _ChainSwitchHoldingRepository(
          solanaAssets: const <DexAsset>[],
          cachedHskAssets: <DexAsset>[
            DexAsset(
              id: 'hsk-usdt',
              symbol: 'USDT',
              name: 'Tether',
              chainKey: DexAssetChainKeys.hskMainnet,
              priceUsd: Decimal.one,
              balance: Decimal.fromInt(3),
              balanceBaseUnits: '3',
            ),
          ],
          refreshedHskAssets: <DexAsset>[
            DexAsset(
              id: 'hsk-wbtc',
              symbol: 'WBTC',
              name: 'Wrapped Bitcoin',
              chainKey: DexAssetChainKeys.hskMainnet,
              priceUsd: Decimal.parse('65000'),
              balance: Decimal.fromInt(4),
              balanceBaseUnits: '4',
            ),
          ],
        );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('USDT'), findsOneWidget);
    expect(find.text('USDC'), findsNothing);

    final RefreshIndicator indicator = tester.widget<RefreshIndicator>(
      find.byType(RefreshIndicator),
    );
    final Future<void> refreshFuture = indicator.onRefresh();
    await tester.pump();

    expect(repository.isHskRefreshPending, isTrue);
    expect(find.text('USDT'), findsOneWidget);

    repository.completeHskRefresh();
    await refreshFuture;
    await tester.pumpAndSettle();

    expect(find.text('USDT'), findsNothing);
    expect(find.text('WBTC'), findsOneWidget);
  });

  testWidgets('DexAssetsPage uses local HSK webp icon for native HSK asset', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk',
            symbol: 'HSK',
            name: 'HashKey',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.parse('0.8'),
            balance: Decimal.fromInt(2),
            balanceBaseUnits: '2',
            isNative: true,
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is Image &&
            widget.image.toString().contains('assets/images/hsk.webp');
      }),
      findsOneWidget,
    );
  });

  testWidgets('DexAssetsPage uses local stablecoin icons for USDT and USDC', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk-usdt',
            symbol: 'USDT',
            name: 'Tether',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.fromInt(2),
            balanceBaseUnits: '2',
            contractAddress: '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029',
            iconUrl: 'https://cdn.example.com/remote-usdt.png',
          ),
          DexAsset(
            id: 'hsk-usdc',
            symbol: 'USDC',
            name: 'USD Coin',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.fromInt(3),
            balanceBaseUnits: '3',
            contractAddress: '0x054ed45810DbBAb8B27668922D110669c9D88D0a',
            iconUrl: 'https://cdn.example.com/remote-usdc.png',
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('USDT'), findsOneWidget);
    expect(find.text('USDC'), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is Image &&
            widget.image.toString().contains('assets/images/usdt.png');
      }),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is Image &&
            widget.image.toString().contains('assets/images/usdc.png');
      }),
      findsOneWidget,
    );
  });

  testWidgets('DexAssetsPage uses local BTC icon for BTC assets', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk-wbtc',
            symbol: 'WBTC',
            name: 'Wrapped Bitcoin',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.fromInt(65000),
            balance: Decimal.one,
            balanceBaseUnits: '1',
            contractAddress: '0x6119CA49a79f5825C8B345F8d7aC36B272565b14',
            iconUrl: 'https://cdn.example.com/remote-wbtc.png',
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('WBTC'), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is SvgPicture &&
            widget.bytesLoader.toString().contains('assets/svgs/btc.svg');
      }),
      findsOneWidget,
    );
  });

  testWidgets('DexAssetsPage uses local ETH icon for ETH assets', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk-weth',
            symbol: 'WETH',
            name: 'Wrapped Ethereum',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.fromInt(3000),
            balance: Decimal.one,
            balanceBaseUnits: '1',
            contractAddress: '0xefd4bC9afD210517803f293ABABd701CaeeCdfd0',
            iconUrl: 'https://cdn.example.com/remote-eth.png',
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('WETH'), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is SvgPicture &&
            widget.bytesLoader.toString().contains('assets/svgs/eth.svg');
      }),
      findsOneWidget,
    );
  });

  testWidgets('DexAssetsPage uses local HSK icon for WHSK assets', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk-whsk',
            symbol: 'WHSK',
            name: 'Wrapped HSK',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.one,
            balanceBaseUnits: '1',
            contractAddress: '0xB210D2120d57b758EE163cFfb43e73728c471Cf1',
            iconUrl: 'https://cdn.example.com/remote-whsk.png',
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('WHSK'), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is Image &&
            widget.image.toString().contains('assets/images/hsk.webp');
      }),
      findsOneWidget,
    );
  });

  testWidgets('DexAssetsPage avoids local stablecoin icon for wrong contract', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk-fake-usdt',
            symbol: 'USDT',
            name: 'Fake Tether',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.fromInt(2),
            balanceBaseUnits: '2',
            contractAddress: '0x1111111111111111111111111111111111111111',
          ),
          DexAsset(
            id: 'hsk-fake-usdc',
            symbol: 'USDC',
            name: 'Fake USD Coin',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.fromInt(3),
            balanceBaseUnits: '3',
            contractAddress: '0x2222222222222222222222222222222222222222',
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('USDT'), findsOneWidget);
    expect(find.text('USDC'), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is Image &&
            widget.image.toString().contains('assets/images/usdt.png');
      }),
      findsNothing,
    );
    expect(
      find.byWidgetPredicate((Widget widget) {
        return widget is Image &&
            widget.image.toString().contains('assets/images/usdc.png');
      }),
      findsNothing,
    );
  });

  testWidgets('DexAssetsPage shows dash when asset price is unavailable', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk',
            symbol: 'HSK',
            name: 'HashKey',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.zero,
            hasPrice: false,
            balance: Decimal.fromInt(2),
            balanceBaseUnits: '2',
            isNative: true,
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(_walletTotalText(tester), '- USD');
    expect(find.text('-'), findsOneWidget);
    expect(find.text('\$0.00'), findsNothing);
  });

  testWidgets('DexAssetsPage total only includes priced assets', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk',
            symbol: 'HSK',
            name: 'HashKey',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.parse('0.5'),
            hasPrice: true,
            balance: Decimal.fromInt(2),
            balanceBaseUnits: '2',
            isNative: true,
          ),
          DexAsset(
            id: 'hsk-unknown',
            symbol: 'UNKNOWN',
            name: 'Unknown',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.zero,
            hasPrice: false,
            balance: Decimal.fromInt(100),
            balanceBaseUnits: '100',
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(_walletTotalText(tester), '1.00 USD');
    expect(find.text('\$1.00'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);
  });

  testWidgets('DexAssetsPage floors HSK balance display', (
    WidgetTester tester,
  ) async {
    final _StaticAssetsRepository repository =
        _StaticAssetsRepository(<DexAsset>[
          DexAsset(
            id: 'hsk',
            symbol: 'HSK',
            name: 'HashKey',
            chainKey: DexAssetChainKeys.hskMainnet,
            priceUsd: Decimal.one,
            balance: Decimal.parse('1.9999999999'),
            balanceBaseUnits: '1999999999900000000',
            isNative: true,
          ),
        ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: DexTheme.light(),
          home: const DexAssetsPage(
            showWalletActions: false,
            wrapWithScope: false,
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('1.99999999'), findsOneWidget);
    expect(find.text('2'), findsNothing);
  });
}

final class _FakeWalletVerificationGate implements WalletVerificationGate {
  _FakeWalletVerificationGate(this.result);

  final WalletLocalAuthResult result;
  int verifyCalls = 0;
  WalletVerificationAction? lastAction;

  @override
  Future<WalletLocalAuthResult> verify({
    required WalletVerificationAction action,
    required String localizedReason,
  }) async {
    verifyCalls++;
    lastAction = action;
    return result;
  }

  @override
  Future<void> stopVerification() async {}
}

final class _CountingRepository implements DexAssetRepository {
  final Map<String, int> _calls = <String, int>{};

  int callsForChain(String chainKey) {
    return _calls[chainKey] ?? 0;
  }

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    _calls.update(chainKey, (int count) => count + 1, ifAbsent: () => 1);
    return Success<List<DexAsset>>(<DexAsset>[
      DexAsset(
        id: '$chainKey-usdc',
        symbol: 'USDC',
        name: 'USD Coin',
        chainKey: chainKey,
        priceUsd: Decimal.one,
        balance: Decimal.one,
        balanceBaseUnits: '1',
      ),
    ]);
  }
}

final class _RefreshHoldingRepository implements DexAssetRepository {
  _RefreshHoldingRepository({
    required List<DexAsset> initialAssets,
    required List<DexAsset> refreshedAssets,
  }) : _initialAssets = List<DexAsset>.unmodifiable(initialAssets),
       _refreshedAssets = List<DexAsset>.unmodifiable(refreshedAssets);

  final List<DexAsset> _initialAssets;
  final List<DexAsset> _refreshedAssets;
  final Completer<void> _refreshCompleter = Completer<void>();
  int _calls = 0;

  bool get isRefreshPending => _calls >= 2 && !_refreshCompleter.isCompleted;

  void completeRefresh() {
    if (_refreshCompleter.isCompleted) {
      return;
    }
    _refreshCompleter.complete();
  }

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    _calls += 1;
    if (_calls == 1) {
      return Success<List<DexAsset>>(_initialAssets);
    }

    await _refreshCompleter.future;
    return Success<List<DexAsset>>(_refreshedAssets);
  }
}

final class _PendingInitialAssetsRepository implements DexAssetRepository {
  final Completer<void> _completer = Completer<void>();

  void complete() {
    if (_completer.isCompleted) {
      return;
    }
    _completer.complete();
  }

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    await _completer.future;
    return Success<List<DexAsset>>(<DexAsset>[
      DexAsset(
        id: '$chainKey-usdc',
        symbol: 'USDC',
        name: 'USD Coin',
        chainKey: chainKey,
        priceUsd: Decimal.one,
        balance: Decimal.one,
        balanceBaseUnits: '1',
      ),
    ]);
  }
}

final class _ChainSwitchHoldingRepository implements DexAssetRepository {
  _ChainSwitchHoldingRepository({
    required List<DexAsset> solanaAssets,
    required List<DexAsset> cachedHskAssets,
    required List<DexAsset> refreshedHskAssets,
  }) : _solanaAssets = List<DexAsset>.unmodifiable(solanaAssets),
       _cachedHskAssets = List<DexAsset>.unmodifiable(cachedHskAssets),
       _refreshedHskAssets = List<DexAsset>.unmodifiable(refreshedHskAssets);

  final List<DexAsset> _solanaAssets;
  final List<DexAsset> _cachedHskAssets;
  final List<DexAsset> _refreshedHskAssets;
  final Completer<void> _hskRefreshCompleter = Completer<void>();
  int _hskCalls = 0;

  bool get isHskRefreshPending =>
      _hskCalls >= 2 && !_hskRefreshCompleter.isCompleted;

  void completeHskRefresh() {
    if (_hskRefreshCompleter.isCompleted) {
      return;
    }
    _hskRefreshCompleter.complete();
  }

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    if (chainKey == DexAssetChainKeys.solanaMainnet) {
      return Success<List<DexAsset>>(_solanaAssets);
    }

    if (chainKey != DexAssetChainKeys.hskMainnet) {
      return const Success<List<DexAsset>>(<DexAsset>[]);
    }

    _hskCalls += 1;
    if (_hskCalls == 1) {
      return Success<List<DexAsset>>(_cachedHskAssets);
    }

    await _hskRefreshCompleter.future;
    return Success<List<DexAsset>>(_refreshedHskAssets);
  }
}

final class _StaticAssetsRepository implements DexAssetRepository {
  const _StaticAssetsRepository(this._assets);

  final List<DexAsset> _assets;

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    return Success<List<DexAsset>>(
      _assets
          .where((DexAsset asset) => asset.chainKey == chainKey)
          .toList(growable: false),
    );
  }
}
