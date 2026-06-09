import 'package:logging/logging.dart';

import '../logging/dex_logger.dart';
import 'keychain.dart';

/// Persists whether the user accepted wallet entry agreements.
final class WalletAgreementRepository {
  WalletAgreementRepository();

  static const String _acceptedKey = 'dex.wallet.agreement.accepted.v1';
  static final Logger _logger = DexLogger.logger('wallet_agreement_repository');

  /// Returns `true` when the wallet agreement was accepted locally.
  Future<bool> hasAccepted() async {
    final String? value = await Keychain.read(_acceptedKey);
    return value == 'true';
  }

  /// Persists the current wallet agreement acceptance state.
  Future<void> setAccepted(bool accepted) async {
    try {
      if (accepted) {
        await Keychain.write(_acceptedKey, 'true');
        return;
      }
      await Keychain.delete(_acceptedKey);
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to persist wallet agreement acceptance.',
        error,
        stackTrace,
      );
    }
  }
}
