import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

/// Localization helpers for package consumers.
final class DexLocalizations {
  const DexLocalizations._();

  static const Set<String> _traditionalChineseRegions = <String>{
    'HK',
    'MO',
    'TW',
  };

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      AppLocalizations.localizationsDelegates;
  static const List<Locale> supportedLocales =
      AppLocalizations.supportedLocales;

  static AppLocalizations of(BuildContext context) {
    final AppLocalizations? localized = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    if (localized != null) {
      return localized;
    }

    final Locale locale =
        Localizations.maybeLocaleOf(context) ?? const Locale('en');
    return _safeLookup(locale);
  }

  static AppLocalizations _safeLookup(Locale locale) {
    try {
      return lookupAppLocalizations(_resolveLookupLocale(locale));
    } catch (_) {
      return lookupAppLocalizations(const Locale('en'));
    }
  }

  static Locale _resolveLookupLocale(Locale locale) {
    if (locale.languageCode != 'zh') {
      return locale;
    }
    final String? scriptCode = locale.scriptCode;
    if (scriptCode != null && scriptCode.isNotEmpty) {
      return locale;
    }

    final String? countryCode = locale.countryCode?.toUpperCase();
    if (!_traditionalChineseRegions.contains(countryCode)) {
      return locale;
    }

    return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
  }
}

extension DexLocalizationContext on BuildContext {
  AppLocalizations get dexL10n => DexLocalizations.of(this);
}
