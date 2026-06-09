import 'package:dex/dex.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

const Locale _englishLocale = Locale('en');
const Locale _simplifiedChineseLocale = Locale('zh');
const Locale _traditionalChineseLocale = Locale.fromSubtags(
  languageCode: 'zh',
  scriptCode: 'Hant',
);
const Set<String> _traditionalChineseRegions = <String>{'HK', 'MO', 'TW'};

const List<Locale> dexExampleSupportedLocales = <Locale>[
  _englishLocale,
  _simplifiedChineseLocale,
  _traditionalChineseLocale,
];

void main() {
  runApp(const DexExampleApp());
}

Locale resolveDexExampleLocale(
  List<Locale>? preferredLocales,
  Iterable<Locale> supportedLocales,
) {
  final Locale? preferredLocale =
      preferredLocales == null || preferredLocales.isEmpty
      ? null
      : preferredLocales.first;
  if (preferredLocale == null) {
    return _englishLocale;
  }

  return switch (preferredLocale.languageCode) {
    'en' => _englishLocale,
    'zh' =>
      _isTraditionalChinese(preferredLocale)
          ? _traditionalChineseLocale
          : _simplifiedChineseLocale,
    _ => _englishLocale,
  };
}

bool _isTraditionalChinese(Locale locale) {
  if (locale.scriptCode == 'Hant') {
    return true;
  }
  return _traditionalChineseRegions.contains(locale.countryCode?.toUpperCase());
}

class DexExampleApp extends StatelessWidget {
  const DexExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dex Example',
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: dexExampleSupportedLocales,
      localeListResolutionCallback: resolveDexExampleLocale,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Builder(
        builder: (BuildContext context) {
          return DexHomePage(
            onSwitchToExchange: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Switch to Exchange tapped')),
              );
            },
          );
        },
      ),
    );
  }
}
