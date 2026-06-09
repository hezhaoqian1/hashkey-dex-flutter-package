import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/l10n/dex_localizations.dart';
import 'package:dex/src/pages/discovery/data/dapp_link_access_guard.dart';
import 'package:dex/src/pages/discovery/data/dapp_model.dart';
import 'package:dex/src/pages/discovery/data/dapp_repository.dart';
import 'package:dex/src/pages/discovery/state/dapp_search_providers.dart';
import 'package:dex/src/pages/discovery/ui/dapp_search_page.dart';

void main() {
  testWidgets('dapp search loading uses Cupertino activity indicator', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_PendingDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: const MaterialApp(
          home: DexDappSearchPage(wrapWithScope: false, showBottomNav: false),
        ),
      ),
    );

    await tester.pump();

    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('dapp search input shows clear icon when text is not empty', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: const MaterialApp(
          home: DexDappSearchPage(wrapWithScope: false, showBottomNav: false),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.close), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'hashkey.com');
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.close), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(find.text('hashkey.com'), findsNothing);
    expect(find.byIcon(Icons.close), findsNothing);
  });

  testWidgets('dapp search input opens URL on keyboard go', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'hashkey.com');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(openedUri, Uri.parse('https://hashkey.com'));
  });

  testWidgets('dapp search input blocks known Solana URLs locally', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'jup.ag');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(openedUri, isNull);
    expect(find.text('This link is blocked.'), findsOneWidget);
  });

  testWidgets('dapp search failure shows refresh action without message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(
            const _FailureDappRepository(
              'This service is unavailable in your region.',
            ),
          ),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: const MaterialApp(
          home: DexDappSearchPage(wrapWithScope: false, showBottomNav: false),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(
      find.text('This service is unavailable in your region.'),
      findsNothing,
    );
    expect(find.text('Refresh'), findsOneWidget);
  });

  testWidgets('dapp search failure localizes refresh action', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(
            const _FailureDappRepository('Unavailable.'),
          ),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: const MaterialApp(
          locale: Locale('zh'),
          localizationsDelegates: DexLocalizations.localizationsDelegates,
          supportedLocales: DexLocalizations.supportedLocales,
          home: DexDappSearchPage(wrapWithScope: false, showBottomNav: false),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('刷新'), findsOneWidget);
    expect(find.text('Refresh'), findsNothing);
  });

  testWidgets('dapp search input ignores non-url text on keyboard go', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'jupiter');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(openedUri, isNull);
  });

  testWidgets('dapp search input blocks blacklisted URL on keyboard go', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.blocked(),
          ),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'example.com');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(openedUri, isNull);
    expect(find.text('This link is blocked.'), findsOneWidget);
  });

  testWidgets('dapp search input blocks URL when verification fails', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.failure(),
          ),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'example.com');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(openedUri, isNull);
    expect(
      find.text('This link could not be verified and was blocked.'),
      findsOneWidget,
    );
  });

  testWidgets('dapp search catalog opens URL without remote verification', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    final _FakeLinkAccessGuard accessGuard = _FakeLinkAccessGuard.failure();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(accessGuard),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.text('HashKeyDex'));
    await tester.pumpAndSettle();

    expect(
      openedUri,
      Uri.parse('https://web-production-3027c.up.railway.app/'),
    );
    expect(accessGuard.domains, isEmpty);
  });

  testWidgets('dapp search catalog hides known Solana URLs before opening', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(
            const _SingleDappRepository(
              DexDapp(id: 'jupiter', name: 'Jupiter', url: 'https://jup.ag'),
            ),
          ),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Jupiter'), findsNothing);
    expect(openedUri, isNull);
  });

  testWidgets('dapp search catalog trusts backend-filtered DApp list', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    final _FakeLinkAccessGuard accessGuard = _FakeLinkAccessGuard.blocked();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(accessGuard),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.text('HashKeyDex'));
    await tester.pumpAndSettle();

    expect(
      openedUri,
      Uri.parse('https://web-production-3027c.up.railway.app/'),
    );
    expect(accessGuard.domains, isEmpty);
    expect(find.text('This link is blocked.'), findsNothing);
  });

  testWidgets('dapp search catalog ignores verifier failure', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    final _FakeLinkAccessGuard accessGuard = _FakeLinkAccessGuard.failure();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
          dexDappLinkAccessGuardProvider.overrideWithValue(accessGuard),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.text('HashKeyDex'));
    await tester.pumpAndSettle();

    expect(
      openedUri,
      Uri.parse('https://web-production-3027c.up.railway.app/'),
    );
    expect(accessGuard.domains, isEmpty);
    expect(
      find.text('This link could not be verified and was blocked.'),
      findsNothing,
    );
  });

  testWidgets('dapp search catalog blocks unsafe URL scheme', (
    WidgetTester tester,
  ) async {
    Uri? openedUri;
    final _FakeLinkAccessGuard accessGuard = _FakeLinkAccessGuard.allowed();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(
            const _SingleDappRepository(
              DexDapp(id: 'unsafe', name: 'Unsafe', url: 'javascript:alert(1)'),
            ),
          ),
          dexDappLinkAccessGuardProvider.overrideWithValue(accessGuard),
        ],
        child: MaterialApp(
          home: DexDappSearchPage(
            wrapWithScope: false,
            showBottomNav: false,
            onOpenUri: (Uri uri) async {
              openedUri = uri;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.text('Unsafe'));
    await tester.pumpAndSettle();

    expect(openedUri, isNull);
    expect(accessGuard.domains, isEmpty);
    expect(
      find.text('This link could not be verified and was blocked.'),
      findsOneWidget,
    );
  });

  testWidgets('dapp search renders local svg icon for catalog dapp', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dexDappRepositoryProvider.overrideWithValue(
            const _LocalIconDappRepository(),
          ),
          dexDappLinkAccessGuardProvider.overrideWithValue(
            _FakeLinkAccessGuard.allowed(),
          ),
        ],
        child: const MaterialApp(
          home: DexDappSearchPage(wrapWithScope: false, showBottomNav: false),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('HSKSwap'), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);
  });
}

final class _SingleDappRepository implements DexDappRepository {
  const _SingleDappRepository(this.dapp);

  final DexDapp dapp;

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    return Success<List<DexDapp>>(<DexDapp>[dapp]);
  }
}

final class _FakeDappRepository implements DexDappRepository {
  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    return const Success<List<DexDapp>>(<DexDapp>[
      DexDapp(
        id: 'hskdex',
        name: 'HashKeyDex',
        url: 'https://web-production-3027c.up.railway.app/',
        description: 'HashKeyDex trading interface',
      ),
    ]);
  }
}

final class _FailureDappRepository implements DexDappRepository {
  const _FailureDappRepository(this.message);

  final String message;

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    return Failure<List<DexDapp>>(DexFailure(message));
  }
}

final class _PendingDappRepository implements DexDappRepository {
  final Completer<Result<List<DexDapp>>> _completer =
      Completer<Result<List<DexDapp>>>();

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) {
    return _completer.future;
  }
}

final class _LocalIconDappRepository implements DexDappRepository {
  const _LocalIconDappRepository();

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    return const Success<List<DexDapp>>(<DexDapp>[
      DexDapp(
        id: 'dapp_hskswap',
        name: 'HSKSwap',
        url: 'https://app.hskswap.com/',
        category: 'Dex',
        description: 'HashKey Chain swap interface.',
        iconUrl: 'assets/svgs/hskswap.svg',
      ),
    ]);
  }
}

final class _FakeLinkAccessGuard implements DexDappLinkAccessGuard {
  _FakeLinkAccessGuard.allowed()
    : _result = Success<DexDappLinkAccessDecision>(
        DexDappLinkAccessDecision.allowed(),
      );

  _FakeLinkAccessGuard.blocked()
    : _result = Success<DexDappLinkAccessDecision>(
        DexDappLinkAccessDecision.blocked(),
      );

  _FakeLinkAccessGuard.failure()
    : _result = const Failure<DexDappLinkAccessDecision>(
        DexFailure('verification failed'),
      );

  final Result<DexDappLinkAccessDecision> _result;
  final List<String> domains = <String>[];

  @override
  Future<Result<DexDappLinkAccessDecision>> checkDomain(String domain) async {
    domains.add(domain);
    return _result;
  }
}
