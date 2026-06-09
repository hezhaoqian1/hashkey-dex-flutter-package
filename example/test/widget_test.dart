import 'package:dex/dex.dart';
import 'package:dex_example/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('resolves unsupported preferred locale to English', () {
    final Locale locale = resolveDexExampleLocale(const <Locale>[
      Locale('ja', 'CN'),
      Locale('zh', 'CN'),
    ], dexExampleSupportedLocales);

    expect(locale, const Locale('en'));
  });

  test('resolves preferred simplified Chinese locale', () {
    final Locale locale = resolveDexExampleLocale(const <Locale>[
      Locale('zh', 'CN'),
      Locale('en'),
    ], dexExampleSupportedLocales);

    expect(locale, const Locale('zh'));
  });

  test('resolves preferred traditional Chinese locale', () {
    final Locale locale = resolveDexExampleLocale(const <Locale>[
      Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'HK',
      ),
      Locale('en'),
    ], dexExampleSupportedLocales);

    expect(
      locale,
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    );
  });

  testWidgets('renders the Dex home page', (WidgetTester tester) async {
    await tester.pumpWidget(const DexExampleApp());

    expect(find.byType(DexHomePage), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
