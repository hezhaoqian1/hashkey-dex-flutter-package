import 'package:flutter/widgets.dart';

import '../../l10n/dex_localizations.dart';
import 'wallet_local_authenticator.dart';

String walletLocalAuthFailureMessage(
  BuildContext context,
  WalletLocalAuthFailure? failure,
) {
  final l10n = context.dexL10n;
  return switch (failure) {
    WalletLocalAuthFailure.canceled => l10n.biometricAuthCanceled,
    WalletLocalAuthFailure.unavailable => l10n.biometricAuthUnavailable,
    WalletLocalAuthFailure.notEnrolled => l10n.biometricAuthNotEnrolled,
    WalletLocalAuthFailure.lockedOut => l10n.biometricAuthLockedOut,
    WalletLocalAuthFailure.inProgress => l10n.biometricAuthInProgress,
    WalletLocalAuthFailure.fallbackRequested ||
    WalletLocalAuthFailure.failed ||
    null => l10n.biometricAuthFailedRetry,
  };
}
