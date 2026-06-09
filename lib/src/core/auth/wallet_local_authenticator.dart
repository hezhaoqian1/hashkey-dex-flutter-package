import 'package:local_auth/local_auth.dart';

/// Result returned after a local user authentication attempt.
final class WalletLocalAuthResult {
  const WalletLocalAuthResult.authenticated() : failure = null;

  const WalletLocalAuthResult.failed(this.failure);

  final WalletLocalAuthFailure? failure;

  bool get isAuthenticated => failure == null;
}

enum WalletLocalAuthFailure {
  canceled,
  unavailable,
  notEnrolled,
  lockedOut,
  inProgress,
  fallbackRequested,
  failed,
}

abstract interface class WalletLocalAuthenticator {
  Future<WalletLocalAuthResult> authenticateForWalletVerification({
    required String localizedReason,
  });

  Future<void> stopAuthentication();
}

/// Authenticates sensitive wallet actions with platform device credentials.
final class LocalAuthWalletAuthenticator implements WalletLocalAuthenticator {
  LocalAuthWalletAuthenticator({LocalAuthentication? localAuthentication})
    : _localAuthentication = localAuthentication ?? LocalAuthentication();

  final LocalAuthentication _localAuthentication;

  @override
  Future<WalletLocalAuthResult> authenticateForWalletVerification({
    required String localizedReason,
  }) async {
    return _authenticate(localizedReason: localizedReason);
  }

  Future<WalletLocalAuthResult> _authenticate({
    required String localizedReason,
  }) async {
    try {
      final bool authenticated = await _localAuthentication.authenticate(
        localizedReason: localizedReason,
        biometricOnly: false,
        sensitiveTransaction: true,
        persistAcrossBackgrounding: false,
      );
      if (authenticated) {
        return const WalletLocalAuthResult.authenticated();
      }
      return const WalletLocalAuthResult.failed(WalletLocalAuthFailure.failed);
    } on LocalAuthException catch (error) {
      return WalletLocalAuthResult.failed(_failureFor(error.code));
    }
  }

  @override
  Future<void> stopAuthentication() async {
    await _localAuthentication.stopAuthentication();
  }

  WalletLocalAuthFailure _failureFor(LocalAuthExceptionCode code) {
    return switch (code) {
      LocalAuthExceptionCode.userCanceled ||
      LocalAuthExceptionCode.systemCanceled ||
      LocalAuthExceptionCode.timeout => WalletLocalAuthFailure.canceled,
      LocalAuthExceptionCode.noCredentialsSet ||
      LocalAuthExceptionCode.noBiometricsEnrolled =>
        WalletLocalAuthFailure.notEnrolled,
      LocalAuthExceptionCode.noBiometricHardware ||
      LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable ||
      LocalAuthExceptionCode.uiUnavailable =>
        WalletLocalAuthFailure.unavailable,
      LocalAuthExceptionCode.temporaryLockout ||
      LocalAuthExceptionCode.biometricLockout =>
        WalletLocalAuthFailure.lockedOut,
      LocalAuthExceptionCode.authInProgress =>
        WalletLocalAuthFailure.inProgress,
      LocalAuthExceptionCode.userRequestedFallback =>
        WalletLocalAuthFailure.fallbackRequested,
      LocalAuthExceptionCode.deviceError ||
      LocalAuthExceptionCode.unknownError => WalletLocalAuthFailure.failed,
    };
  }
}
