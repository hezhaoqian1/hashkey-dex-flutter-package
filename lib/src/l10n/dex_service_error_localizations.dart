import '../core/http/dex_service_error_mapper.dart';
import 'generated/app_localizations.dart';

String dexServiceUserErrorMessage(
  DexServiceUserError error,
  AppLocalizations l10n,
) {
  return switch (error) {
    DexServiceUserError.kytGuardBlocked => l10n.kytGuardBlocked,
  };
}

String? dexServiceLocalizedMessageForError(
  Object? error,
  AppLocalizations l10n,
) {
  final DexServiceUserError? userError = dexServiceUserErrorForError(error);
  if (userError == null) {
    return null;
  }
  return dexServiceUserErrorMessage(userError, l10n);
}
