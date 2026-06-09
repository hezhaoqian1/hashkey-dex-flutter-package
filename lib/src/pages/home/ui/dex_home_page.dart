import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/dex_scope.dart';
import '../../../core/logging/dex_debug_console.dart';
import '../../../core/logging/dex_logger.dart';
import '../../../l10n/dex_localizations.dart';
import '../../assets/ui/dex_assets_page.dart';
import '../../discovery/ui/dapp_search_page.dart';
import '../../withdraw/data/withdraw_service.dart';
import '../state/dex_home_providers.dart';
import '../state/dex_home_state.dart';

/// Startup page that checks whether a local wallet credential exists.
class DexHomePage extends StatelessWidget {
  const DexHomePage({
    this.onOpenUserAgreement,
    this.onOpenPrivacyPolicy,
    this.onSwitchToExchange,
    super.key,
  });

  final VoidCallback? onOpenUserAgreement;
  final VoidCallback? onOpenPrivacyPolicy;

  /// Called when the Wallet header chip asks the host to show Exchange.
  final VoidCallback? onSwitchToExchange;

  @override
  Widget build(BuildContext context) {
    return DexScope(
      child: _DexHomeBody(
        onOpenUserAgreement: onOpenUserAgreement,
        onOpenPrivacyPolicy: onOpenPrivacyPolicy,
        onSwitchToExchange: onSwitchToExchange,
      ),
    );
  }
}

class _DexHomeBody extends ConsumerStatefulWidget {
  const _DexHomeBody({
    required this.onOpenUserAgreement,
    required this.onOpenPrivacyPolicy,
    this.onSwitchToExchange,
  });

  final VoidCallback? onOpenUserAgreement;
  final VoidCallback? onOpenPrivacyPolicy;

  final VoidCallback? onSwitchToExchange;

  @override
  ConsumerState<_DexHomeBody> createState() => _DexHomeBodyState();
}

class _DexHomeBodyState extends ConsumerState<_DexHomeBody> {
  int _selectedTabIndex = 1;

  @override
  void initState() {
    super.initState();
    DexLogger.configure();
    DexDebugConsole.attach(context);
    Future<void>.microtask(
      () => ref.read(dexHomeNotifierProvider.notifier).bootstrap(),
    );
  }

  @override
  void dispose() {
    DexDebugConsole.detach();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DexHomeState state = ref.watch(dexHomeNotifierProvider);
    final Widget child = switch (state.status) {
      DexHomeStatus.checking => const _HomeCheckingView(
        key: ValueKey<String>('home_checking'),
      ),
      DexHomeStatus.authenticating => const _HomeCheckingView(
        key: ValueKey<String>('home_authenticating'),
        useAuthenticatingMessage: true,
      ),
      DexHomeStatus.walletMissing => _HomeTabsShell(
        selectedTabIndex: _selectedTabIndex,
        homePage: DexDappSearchPage(
          key: const ValueKey<String>('home_wallet_missing_tab_home'),
          wrapWithScope: false,
          currentTabIndex: 0,
          onBottomTabSelected: _onBottomTabSelected,
        ),
        walletPage: DexAssetsPage(
          key: const ValueKey<String>('home_wallet_missing_tab_wallet'),
          wrapWithScope: false,
          showWalletActions: true,
          currentTabIndex: 1,
          onBottomTabSelected: _onBottomTabSelected,
          onOpenSearch: _switchToHomeTab,
          onMnemonicConfirmed: (String mnemonic) {
            return ref
                .read(dexHomeNotifierProvider.notifier)
                .saveMnemonic(mnemonic);
          },
          onOpenUserAgreement: widget.onOpenUserAgreement,
          onOpenPrivacyPolicy: widget.onOpenPrivacyPolicy,
          onSwitchToExchange: widget.onSwitchToExchange,
        ),
      ),
      DexHomeStatus.ready => _HomeTabsShell(
        selectedTabIndex: _selectedTabIndex,
        homePage: DexDappSearchPage(
          key: const ValueKey<String>('home_ready_tab_home'),
          wrapWithScope: false,
          walletAddress: state.evmAddress,
          currentTabIndex: 0,
          onBottomTabSelected: _onBottomTabSelected,
        ),
        walletPage: DexAssetsPage(
          key: const ValueKey<String>('home_ready_tab_wallet'),
          wrapWithScope: false,
          showWalletActions: false,
          currentTabIndex: 1,
          walletAddress: state.evmAddress,
          evmWalletAddress: state.evmAddress,
          onBottomTabSelected: _onBottomTabSelected,
          onOpenSearch: _switchToHomeTab,
          onWithdrawSubmitted: (request) {
            return ref.read(dexWithdrawServiceProvider).submit(request);
          },
          onDeleteWallet: () {
            return ref.read(dexHomeNotifierProvider.notifier).clearWallet();
          },
          onSwitchToExchange: widget.onSwitchToExchange,
        ),
      ),
      DexHomeStatus.failure => _HomeErrorView(
        key: const ValueKey<String>('home_failure'),
        message: _resolveFailureMessage(context, state),
        onRetry: () => ref.read(dexHomeNotifierProvider.notifier).bootstrap(),
      ),
    };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: child,
    );
  }

  void _switchToHomeTab() {
    _onBottomTabSelected(0);
  }

  String _resolveFailureMessage(BuildContext context, DexHomeState state) {
    final String? message = state.message;
    if (message != null && message.trim().isNotEmpty) {
      return message;
    }

    return switch (state.failureKey) {
      DexHomeFailureKey.localWalletCheckFailed =>
        context.dexL10n.homeLocalWalletCheckFailed,
      DexHomeFailureKey.walletAuthFailedRetry =>
        context.dexL10n.homeAuthFailedRetry,
      DexHomeFailureKey.networkRestrictedSwitchNetworkRetry =>
        context.dexL10n.homeNetworkRestrictedSwitchNetworkRetry,
      null => context.dexL10n.homeLocalWalletCheckFailed,
    };
  }

  void _onBottomTabSelected(int index) {
    if (_selectedTabIndex == index) {
      return;
    }
    setState(() {
      _selectedTabIndex = index;
    });
  }
}

class _HomeTabsShell extends StatefulWidget {
  const _HomeTabsShell({
    required this.selectedTabIndex,
    required this.homePage,
    required this.walletPage,
  });

  final int selectedTabIndex;
  final Widget homePage;
  final Widget walletPage;

  @override
  State<_HomeTabsShell> createState() => _HomeTabsShellState();
}

@visibleForTesting
Widget debugBuildHomeTabsShell({
  required int selectedTabIndex,
  required Widget homePage,
  required Widget walletPage,
}) {
  return _HomeTabsShell(
    selectedTabIndex: selectedTabIndex,
    homePage: homePage,
    walletPage: walletPage,
  );
}

class _HomeTabsShellState extends State<_HomeTabsShell> {
  late final Set<int> _loadedTabIndexes = <int>{
    _normalizedIndex(widget.selectedTabIndex),
  };

  @override
  void didUpdateWidget(_HomeTabsShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    _loadedTabIndexes.add(_normalizedIndex(widget.selectedTabIndex));
  }

  @override
  Widget build(BuildContext context) {
    final int selectedIndex = _normalizedIndex(widget.selectedTabIndex);
    return IndexedStack(
      index: selectedIndex,
      children: <Widget>[
        _loadedTabIndexes.contains(0)
            ? widget.homePage
            : const SizedBox.shrink(),
        _loadedTabIndexes.contains(1)
            ? widget.walletPage
            : const SizedBox.shrink(),
      ],
    );
  }

  int _normalizedIndex(int value) {
    return value.clamp(0, 1);
  }
}

class _HomeCheckingView extends StatelessWidget {
  const _HomeCheckingView({this.useAuthenticatingMessage = false, super.key});

  final bool useAuthenticatingMessage;

  @override
  Widget build(BuildContext context) {
    final String message = useAuthenticatingMessage
        ? context.dexL10n.homeAuthenticatingWallet
        : context.dexL10n.loading;
    return Scaffold(
      backgroundColor: Color(0xFFF7F7FB),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(height: 12),
            Text(message, style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _HomeErrorView extends StatelessWidget {
  const _HomeErrorView({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: onRetry,
                      child: Text(context.dexL10n.retry),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
