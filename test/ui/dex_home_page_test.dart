import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/pages/home/ui/dex_home_page.dart';

void main() {
  testWidgets('Home tabs lazily mount the dapp tab', (
    WidgetTester tester,
  ) async {
    int dappBuilds = 0;
    int walletBuilds = 0;

    Widget buildShell(int selectedTabIndex) {
      return MaterialApp(
        home: debugBuildHomeTabsShell(
          selectedTabIndex: selectedTabIndex,
          homePage: _InitCounter(
            key: const ValueKey<String>('dapp_tab'),
            onInit: () => dappBuilds++,
            child: const Text('DApp'),
          ),
          walletPage: _InitCounter(
            key: const ValueKey<String>('wallet_tab'),
            onInit: () => walletBuilds++,
            child: const Text('Wallet'),
          ),
        ),
      );
    }

    await tester.pumpWidget(buildShell(1));

    expect(dappBuilds, 0);
    expect(walletBuilds, 1);
    expect(find.text('Wallet'), findsOneWidget);
    expect(find.text('DApp'), findsNothing);

    await tester.pumpWidget(buildShell(0));

    expect(dappBuilds, 1);
    expect(walletBuilds, 1);
    expect(find.text('DApp'), findsOneWidget);

    await tester.pumpWidget(buildShell(1));

    expect(dappBuilds, 1);
    expect(walletBuilds, 1);
    expect(find.text('Wallet'), findsOneWidget);
  });
}

class _InitCounter extends StatefulWidget {
  const _InitCounter({required this.onInit, required this.child, super.key});

  final VoidCallback onInit;
  final Widget child;

  @override
  State<_InitCounter> createState() => _InitCounterState();
}

class _InitCounterState extends State<_InitCounter> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
