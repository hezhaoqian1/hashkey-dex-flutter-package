import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/http/dex_service_error_mapper.dart';
import 'package:dex/src/l10n/dex_localizations.dart';
import 'package:dex/src/l10n/dex_service_error_localizations.dart';
import 'package:dex/src/l10n/generated/app_localizations.dart';

void main() {
  test('maps KYT guard block to localized messages', () {
    final AppLocalizations en = lookupAppLocalizations(const Locale('en'));
    final AppLocalizations zh = lookupAppLocalizations(const Locale('zh'));
    final AppLocalizations zhHant = lookupAppLocalizations(
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    );

    expect(
      dexServiceUserErrorMessage(DexServiceUserError.kytGuardBlocked, en),
      'This address did not pass the security risk check. Transfers are not supported.',
    );
    expect(
      dexServiceUserErrorMessage(DexServiceUserError.kytGuardBlocked, zh),
      '该地址未通过安全风控校验，暂不支持转账。',
    );
    expect(
      dexServiceUserErrorMessage(DexServiceUserError.kytGuardBlocked, zhHant),
      '該地址未通過安全風控校驗，暫不支援轉賬。',
    );
  });

  testWidgets('maps regional traditional Chinese host locales to zh_Hant', (
    WidgetTester tester,
  ) async {
    for (final Locale locale in <Locale>[
      const Locale('zh', 'TW'),
      const Locale('zh', 'HK'),
      const Locale('zh', 'MO'),
    ]) {
      final AppLocalizations l10n = await _lookupWithHostLocale(tester, locale);

      expect(l10n.wallet, '錢包', reason: locale.toString());
      expect(l10n.kytGuardBlocked, '該地址未通過安全風控校驗，暫不支援轉賬。');
    }
  });

  testWidgets('uses English when the host locale is not supported', (
    WidgetTester tester,
  ) async {
    final AppLocalizations l10n = await _lookupWithHostLocale(
      tester,
      const Locale('ja'),
    );

    expect(l10n.wallet, 'Wallet');
    expect(
      l10n.kytGuardBlocked,
      'This address did not pass the security risk check. Transfers are not supported.',
    );
  });

  testWidgets('uses traditional Chinese for a zh_Hant host locale', (
    WidgetTester tester,
  ) async {
    final AppLocalizations l10n = await _lookupWithHostLocale(
      tester,
      const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'HK',
      ),
    );

    expect(l10n.wallet, '錢包');
    expect(l10n.refresh, '刷新');
  });
}

Future<AppLocalizations> _lookupWithHostLocale(
  WidgetTester tester,
  Locale locale,
) async {
  late AppLocalizations l10n;
  await tester.pumpWidget(
    Localizations(
      locale: locale,
      delegates: const <LocalizationsDelegate<dynamic>>[
        DefaultWidgetsLocalizations.delegate,
      ],
      child: Builder(
        builder: (BuildContext context) {
          l10n = DexLocalizations.of(context);
          return const SizedBox.shrink();
        },
      ),
    ),
  );
  return l10n;
}
