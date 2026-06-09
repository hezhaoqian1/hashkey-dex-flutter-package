import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'wallet_local_authenticator.dart';

final Provider<WalletLocalAuthenticator> walletLocalAuthenticatorProvider =
    Provider<WalletLocalAuthenticator>((Ref ref) {
      return LocalAuthWalletAuthenticator();
    });

final Provider<WalletVerificationGate> walletVerificationGateProvider =
    Provider<WalletVerificationGate>((Ref ref) {
      return LocalAuthWalletVerificationGate(
        localAuthenticator: ref.watch(walletLocalAuthenticatorProvider),
      );
    });

/// Verifies device ownership before sensitive wallet actions continue.
abstract interface class WalletVerificationGate {
  Future<WalletLocalAuthResult> verify({
    required WalletVerificationAction action,
    required String localizedReason,
  });

  Future<void> stopVerification();
}

enum WalletVerificationAction {
  createWallet,
  importWallet,
  deleteWallet,
  revealMnemonic,
  transfer,
  dappSignMessage,
  dappSendTransaction,
}

enum WalletVerificationTiming {
  beforeSecretRead,
  beforeSecretPersist,
  beforeSecretDelete,
  beforeSigning,
  beforeBroadcast,
}

class WalletVerificationRequired {
  const WalletVerificationRequired(this.action, {required this.timing});

  final WalletVerificationAction action;
  final WalletVerificationTiming timing;
}

final class LocalAuthWalletVerificationGate implements WalletVerificationGate {
  const LocalAuthWalletVerificationGate({
    required WalletLocalAuthenticator localAuthenticator,
  }) : _localAuthenticator = localAuthenticator;

  final WalletLocalAuthenticator _localAuthenticator;

  @override
  Future<WalletLocalAuthResult> verify({
    required WalletVerificationAction action,
    required String localizedReason,
  }) {
    return _localAuthenticator.authenticateForWalletVerification(
      localizedReason: localizedReason,
    );
  }

  @override
  Future<void> stopVerification() {
    return _localAuthenticator.stopAuthentication();
  }
}
