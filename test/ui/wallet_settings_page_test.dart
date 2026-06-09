import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/auth/wallet_local_authenticator.dart';
import 'package:dex/src/core/auth/wallet_verification_gate.dart';
import 'package:dex/src/core/storage/wallet_mnemonic_repository.dart';
import 'package:dex/src/l10n/dex_localizations.dart';
import 'package:dex/src/pages/assets/ui/wallet_settings_page.dart';

void main() {
  const String mnemonic =
      'abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon abandon about';

  testWidgets('does not read mnemonic before reveal authentication succeeds', (
    WidgetTester tester,
  ) async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator(
          const WalletLocalAuthResult.authenticated(),
        );

    await tester.pumpWidget(
      _TestApp(
        child: WalletExportMnemonicPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
        ),
      ),
    );

    expect(repository.readMnemonicCalls, 0);
    expect(find.text('abandon'), findsNothing);
    expect(find.text('••••'), findsNWidgets(12));

    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();

    expect(authenticator.authenticateCalls, 1);
    expect(repository.readMnemonicCalls, 1);
    expect(find.text('abandon'), findsNWidgets(11));
    expect(find.text('about'), findsOneWidget);
    expect(find.text('Hide'), findsOneWidget);
  });

  testWidgets('does not read mnemonic when reveal authentication fails', (
    WidgetTester tester,
  ) async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator(
          const WalletLocalAuthResult.failed(
            WalletLocalAuthFailure.notEnrolled,
          ),
        );

    await tester.pumpWidget(
      _TestApp(
        child: WalletExportMnemonicPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();

    expect(authenticator.authenticateCalls, 1);
    expect(repository.readMnemonicCalls, 0);
    expect(find.text('abandon'), findsNothing);
    expect(
      find.text(
        'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('hide clears revealed mnemonic until user authenticates again', (
    WidgetTester tester,
  ) async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator(
          const WalletLocalAuthResult.authenticated(),
        );

    await tester.pumpWidget(
      _TestApp(
        child: WalletExportMnemonicPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hide'));
    await tester.pumpAndSettle();

    expect(find.text('abandon'), findsNothing);
    expect(find.text('••••'), findsNWidgets(12));
    expect(find.text('Reveal'), findsOneWidget);
    expect(repository.readMnemonicCalls, 1);
  });

  testWidgets(
    'backgrounding clears revealed mnemonic and stops authentication',
    (WidgetTester tester) async {
      final _FakeWalletMnemonicRepository repository =
          _FakeWalletMnemonicRepository(mnemonic);
      final _FakeWalletLocalAuthenticator authenticator =
          _FakeWalletLocalAuthenticator(
            const WalletLocalAuthResult.authenticated(),
          );

      await tester.pumpWidget(
        _TestApp(
          child: WalletExportMnemonicPage(
            walletRepository: repository,
            verificationGate: LocalAuthWalletVerificationGate(
              localAuthenticator: authenticator,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Reveal'));
      await tester.pumpAndSettle();

      await _sendLifecycleState(tester, AppLifecycleState.inactive);
      await _sendLifecycleState(tester, AppLifecycleState.hidden);
      await _sendLifecycleState(tester, AppLifecycleState.paused);
      await tester.pumpAndSettle();

      expect(find.text('abandon'), findsNothing);
      expect(find.text('••••'), findsNWidgets(12));
      expect(authenticator.stopCalls, 1);
    },
  );

  testWidgets('inactive biometric prompt does not cancel authentication', (
    WidgetTester tester,
  ) async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator.pending();

    await tester.pumpWidget(
      _TestApp(
        child: WalletExportMnemonicPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Reveal'));
    await tester.pump();
    await _sendLifecycleState(tester, AppLifecycleState.inactive);
    await tester.pump();

    expect(authenticator.authenticateCalls, 1);
    expect(authenticator.stopCalls, 0);
    expect(repository.readMnemonicCalls, 0);

    authenticator.complete(const WalletLocalAuthResult.authenticated());
    await tester.pumpAndSettle();

    expect(repository.readMnemonicCalls, 1);
    expect(find.text('abandon'), findsNWidgets(11));
    expect(find.text('Hide'), findsOneWidget);
  });

  testWidgets('shows delete wallet confirmation sheet from settings', (
    WidgetTester tester,
  ) async {
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator(
          const WalletLocalAuthResult.authenticated(),
        );

    await tester.pumpWidget(
      _TestApp(
        child: WalletSettingsPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
        ),
      ),
    );

    expect(find.text('Delete Wallet'), findsOneWidget);

    await tester.tap(find.text('Delete Wallet'));
    await tester.pumpAndSettle();

    expect(find.text('Delete this wallet?'), findsOneWidget);
    expect(find.text('Confirm Delete'), findsOneWidget);
  });

  testWidgets('deletes wallet only after delete authentication succeeds', (
    WidgetTester tester,
  ) async {
    int deleteCalls = 0;
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator(
          const WalletLocalAuthResult.authenticated(),
        );

    await tester.pumpWidget(
      _TestApp(
        child: WalletSettingsPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
          onDeleteWallet: () async {
            deleteCalls++;
          },
        ),
      ),
    );

    await tester.tap(find.text('Delete Wallet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm Delete'));
    await tester.pumpAndSettle();

    expect(authenticator.authenticateCalls, 1);
    expect(deleteCalls, 1);
    expect(repository.clearMnemonicCalls, 0);
  });

  testWidgets('keeps wallet when delete authentication fails', (
    WidgetTester tester,
  ) async {
    int deleteCalls = 0;
    final _FakeWalletMnemonicRepository repository =
        _FakeWalletMnemonicRepository(mnemonic);
    final _FakeWalletLocalAuthenticator authenticator =
        _FakeWalletLocalAuthenticator(
          const WalletLocalAuthResult.failed(
            WalletLocalAuthFailure.notEnrolled,
          ),
        );

    await tester.pumpWidget(
      _TestApp(
        child: WalletSettingsPage(
          walletRepository: repository,
          verificationGate: LocalAuthWalletVerificationGate(
            localAuthenticator: authenticator,
          ),
          onDeleteWallet: () async {
            deleteCalls++;
          },
        ),
      ),
    );

    await tester.tap(find.text('Delete Wallet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm Delete'));
    await tester.pumpAndSettle();

    expect(authenticator.authenticateCalls, 1);
    expect(deleteCalls, 0);
    expect(repository.clearMnemonicCalls, 0);
    expect(
      find.text(
        'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.',
      ),
      findsOneWidget,
    );
  });
}

Future<void> _sendLifecycleState(
  WidgetTester tester,
  AppLifecycleState state,
) async {
  final ByteData? message = const StringCodec().encodeMessage(state.toString());
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    'flutter/lifecycle',
    message,
    (_) {},
  );
}

final class _TestApp extends StatelessWidget {
  const _TestApp({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: DexLocalizations.localizationsDelegates,
      supportedLocales: DexLocalizations.supportedLocales,
      home: child,
    );
  }
}

final class _FakeWalletMnemonicRepository implements WalletMnemonicRepository {
  _FakeWalletMnemonicRepository(this.mnemonic);

  final String? mnemonic;
  int readMnemonicCalls = 0;
  int clearMnemonicCalls = 0;

  @override
  Future<void> clearMnemonic() async {
    clearMnemonicCalls++;
  }

  @override
  Future<String?> readMnemonic() async {
    readMnemonicCalls++;
    return mnemonic;
  }

  @override
  Future<WalletCredential?> readWalletCredential() async {
    if (mnemonic == null) {
      return null;
    }
    return MnemonicWalletCredential(mnemonic!);
  }

  @override
  Future<void> saveMnemonic(String mnemonic) async {}
}

final class _FakeWalletLocalAuthenticator implements WalletLocalAuthenticator {
  _FakeWalletLocalAuthenticator(this.result);

  _FakeWalletLocalAuthenticator.pending() : result = null;

  final WalletLocalAuthResult? result;
  Completer<WalletLocalAuthResult>? _pendingCompleter;
  int authenticateCalls = 0;
  int stopCalls = 0;

  @override
  Future<WalletLocalAuthResult> authenticateForWalletVerification({
    required String localizedReason,
  }) async {
    authenticateCalls++;
    final WalletLocalAuthResult? immediateResult = result;
    if (immediateResult == null) {
      final Completer<WalletLocalAuthResult> completer =
          Completer<WalletLocalAuthResult>();
      _pendingCompleter = completer;
      return completer.future;
    }
    return immediateResult;
  }

  void complete(WalletLocalAuthResult authResult) {
    _pendingCompleter?.complete(authResult);
    _pendingCompleter = null;
  }

  @override
  Future<void> stopAuthentication() async {
    stopCalls++;
  }
}
