import 'dart:async';
import 'dart:math';

import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/auth/dex_auth_lifecycle.dart';
import '../../../core/auth/wallet_local_auth_messages.dart';
import '../../../core/auth/wallet_local_authenticator.dart';
import '../../../core/auth/wallet_verification_gate.dart';
import '../../../core/amount/amount_units.dart';
import '../../../core/chain/crypto/mnemonic.dart';
import '../../../core/chain/evm/evm_account.dart';
import '../../../core/di/dex_scope.dart';
import '../../../core/format/number_formatters.dart';
import '../../../core/logging/dex_debug_console.dart';
import '../../../core/storage/wallet_agreement_repository.dart';
import '../../../core/ui/dex_toast.dart';
import '../../../l10n/dex_localizations.dart';
import '../../../theme/dex_colors.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/dex_back_app_bar.dart';
import '../../../widgets/dex_main_bottom_nav.dart';
import '../data/asset_chain_keys.dart';
import '../data/asset_model.dart';
import '../data/withdraw_request.dart';
import '../state/dex_assets_providers.dart';
import '../state/dex_assets_state.dart';
import '../../withdraw/ui/withdraw_page.dart';
import 'wallet_settings_page.dart';

Decimal _readAssetBalance(DexAsset asset) {
  try {
    return asset.balance;
  } catch (_) {
    return Decimal.zero;
  }
}

Decimal _readAssetPriceUsd(DexAsset asset) {
  try {
    return asset.priceUsd;
  } catch (_) {
    return Decimal.zero;
  }
}

Decimal _readAssetUsdValue(DexAsset asset) {
  return _readAssetBalance(asset) * _readAssetPriceUsd(asset);
}

bool _canValueAsset(DexAsset asset) {
  return asset.hasPrice;
}

const String _customerSupportEmail = 'dex@hashkey.com';
const String _userAgreementUrl = 'https://wallet.hashkey.com/terms-of-use';
const String _privacyPolicyUrl = 'https://wallet.hashkey.com/privacy-policy';
const String _hskUsdtContractAddress =
    '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029';
const String _hskUsdcContractAddress =
    '0x054ed45810dbbab8b27668922d110669c9d88d0a';
const String _hskWbtcContractAddress =
    '0x6119ca49a79f5825c8b345f8d7ac36b272565b14';
const String _hskWethContractAddress =
    '0xefd4bc9afd210517803f293ababd701caeecdfd0';
const String _hskWhskContractAddress =
    '0xb210d2120d57b758ee163cffb43e73728c471cf1';
const Duration _debugConsoleUnlockHoldDuration = Duration(seconds: 7);

enum _WalletChain {
  hsk(chainKey: DexAssetChainKeys.hskMainnet, networkLabel: 'HashKey');

  const _WalletChain({required this.chainKey, required this.networkLabel});

  final String chainKey;
  final String networkLabel;
}

void _enableReleaseDebugConsole(BuildContext context) {
  if (!kReleaseMode || DexDebugConsole.enabled) {
    return;
  }

  unawaited(HapticFeedback.mediumImpact());
  DexDebugConsole.setEnabled(true, context: context);
}

class DexAssetsPage extends StatelessWidget {
  const DexAssetsPage({
    this.loadOnInit = true,
    this.showWalletActions = false,
    this.wrapWithScope = true,
    this.currentTabIndex = 1,
    this.mnemonicGenerator,
    this.onMnemonicConfirmed,
    this.walletAddress,
    this.evmWalletAddress,
    this.onOpenSearch,
    this.onSwitchToExchange,
    this.onBottomTabSelected,
    this.onDepositPressed,
    this.onWithdrawPressed,
    this.onWithdrawSubmitted,
    this.onDeleteWallet,
    this.onOpenUserAgreement,
    this.onOpenPrivacyPolicy,
    super.key,
  });

  final bool loadOnInit;
  final bool showWalletActions;
  final bool wrapWithScope;
  final int currentTabIndex;
  final String Function()? mnemonicGenerator;
  final Future<void> Function(String mnemonic)? onMnemonicConfirmed;
  final String? walletAddress;
  final String? evmWalletAddress;
  final VoidCallback? onOpenSearch;

  /// Called from the Wallet header chip to let the host show Exchange.
  final VoidCallback? onSwitchToExchange;
  final ValueChanged<int>? onBottomTabSelected;
  final VoidCallback? onDepositPressed;
  final VoidCallback? onWithdrawPressed;
  final Future<String> Function(DexWithdrawRequest request)?
  onWithdrawSubmitted;
  final Future<void> Function()? onDeleteWallet;
  final VoidCallback? onOpenUserAgreement;
  final VoidCallback? onOpenPrivacyPolicy;

  @override
  Widget build(BuildContext context) {
    final Widget child = _DexAssetsPageRiverpod(
      loadOnInit: loadOnInit,
      showWalletActions: showWalletActions,
      currentTabIndex: currentTabIndex,
      mnemonicGenerator: mnemonicGenerator,
      onMnemonicConfirmed: onMnemonicConfirmed,
      walletAddress: walletAddress,
      evmWalletAddress: evmWalletAddress,
      onOpenSearch: onOpenSearch,
      onSwitchToExchange: onSwitchToExchange,
      onBottomTabSelected: onBottomTabSelected,
      onDepositPressed: onDepositPressed,
      onWithdrawPressed: onWithdrawPressed,
      onWithdrawSubmitted: onWithdrawSubmitted,
      onDeleteWallet: onDeleteWallet,
      onOpenUserAgreement: onOpenUserAgreement,
      onOpenPrivacyPolicy: onOpenPrivacyPolicy,
    );
    if (!wrapWithScope) {
      return child;
    }
    return DexScope(child: child);
  }
}

class _DexAssetsPageRiverpod extends ConsumerStatefulWidget {
  const _DexAssetsPageRiverpod({
    required this.loadOnInit,
    required this.showWalletActions,
    required this.currentTabIndex,
    required this.mnemonicGenerator,
    required this.onMnemonicConfirmed,
    required this.walletAddress,
    required this.evmWalletAddress,
    required this.onOpenSearch,
    required this.onSwitchToExchange,
    required this.onBottomTabSelected,
    required this.onDepositPressed,
    required this.onWithdrawPressed,
    required this.onWithdrawSubmitted,
    required this.onDeleteWallet,
    required this.onOpenUserAgreement,
    required this.onOpenPrivacyPolicy,
  });

  final bool loadOnInit;
  final bool showWalletActions;
  final int currentTabIndex;
  final String Function()? mnemonicGenerator;
  final Future<void> Function(String mnemonic)? onMnemonicConfirmed;
  final String? walletAddress;
  final String? evmWalletAddress;
  final VoidCallback? onOpenSearch;
  final VoidCallback? onSwitchToExchange;
  final ValueChanged<int>? onBottomTabSelected;
  final VoidCallback? onDepositPressed;
  final VoidCallback? onWithdrawPressed;
  final Future<String> Function(DexWithdrawRequest request)?
  onWithdrawSubmitted;
  final Future<void> Function()? onDeleteWallet;
  final VoidCallback? onOpenUserAgreement;
  final VoidCallback? onOpenPrivacyPolicy;

  @override
  ConsumerState<_DexAssetsPageRiverpod> createState() {
    return _DexAssetsPageRiverpodState();
  }
}

class _DexAssetsPageRiverpodState extends ConsumerState<_DexAssetsPageRiverpod>
    with WidgetsBindingObserver {
  static const Duration _autoRefreshInterval = Duration(seconds: 30);
  final _WalletChain _selectedChain = _WalletChain.hsk;
  Timer? _autoRefreshTimer;
  late final DexAuthLifecycleController _authLifecycle;
  late DexAuthLifecycleStatus _lastAuthStatus;

  String? _walletAddressForChain(_WalletChain chain) {
    final String legacyAddress = widget.walletAddress?.trim() ?? '';
    final String? legacyEvmAddress = EvmAccount.isValidAddress(legacyAddress)
        ? legacyAddress
        : null;

    return widget.evmWalletAddress ?? legacyEvmAddress;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _authLifecycle = DexAuthLifecycleController.instance;
    _lastAuthStatus = _authLifecycle.status;
    _authLifecycle.addListener(_handleAuthLifecycleChanged);
    if (widget.loadOnInit && !widget.showWalletActions) {
      Future<void>.microtask(
        () => _loadSelectedChain(_selectedChain, showLoading: false),
      );
      if (!_authLifecycle.status.blocksBackgroundRefresh) {
        _startAutoRefreshTimer();
      }
    }
  }

  @override
  void didUpdateWidget(covariant _DexAssetsPageRiverpod oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bool shouldLoad = widget.loadOnInit && !widget.showWalletActions;
    if (!shouldLoad) {
      _stopAutoRefreshTimer();
      return;
    }

    if (!oldWidget.loadOnInit || oldWidget.showWalletActions) {
      Future<void>.microtask(
        () => _loadSelectedChain(_selectedChain, showLoading: false),
      );
      if (!_authLifecycle.status.blocksBackgroundRefresh) {
        _startAutoRefreshTimer();
      }
      return;
    }

    final String oldLegacyAddress = oldWidget.walletAddress?.trim() ?? '';
    final String newLegacyAddress = widget.walletAddress?.trim() ?? '';
    final String oldEvmAddress = oldWidget.evmWalletAddress?.trim() ?? '';
    final String newEvmAddress = widget.evmWalletAddress?.trim() ?? '';

    final bool walletAddressChanged =
        oldLegacyAddress != newLegacyAddress || oldEvmAddress != newEvmAddress;
    if (walletAddressChanged) {
      Future<void>.microtask(_refreshSelectedChainSilently);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _authLifecycle.removeListener(_handleAuthLifecycleChanged);
    _stopAutoRefreshTimer();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        !_authLifecycle.status.blocksBackgroundRefresh) {
      _refreshSelectedChainSilently();
    }
  }

  @override
  Widget build(BuildContext context) {
    final DexAssetsState state = ref.watch(dexAssetsNotifierProvider);
    final List<DexAsset> selectedAssets = state.assets
        .where((DexAsset asset) => asset.chainKey == _selectedChain.chainKey)
        .toList(growable: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: widget.showWalletActions
            ? _WalletOnboardingView(
                onCreateWallet: _showCreateWalletSheet,
                onImportWallet: _showImportWalletSheet,
                onOpenCustomerSupport: _showCustomerSupportSheet,
                onSwitchToExchange: widget.onSwitchToExchange,
                onOpenUserAgreement: widget.onOpenUserAgreement,
                onOpenPrivacyPolicy: widget.onOpenPrivacyPolicy,
              )
            : _WalletOverviewView(
                state: state,
                assets: selectedAssets,
                selectedChain: _selectedChain,
                walletAddress: _walletAddressForChain(_selectedChain),
                onRefresh: _refreshSelectedChainSilently,
                onRetry: () {
                  _loadSelectedChain(_selectedChain, showLoading: true);
                },
                onOpenCustomerSupport: _showCustomerSupportSheet,
                onOpenSettings: _openWalletSettings,
                onSwitchToExchange: widget.onSwitchToExchange,
                onDeposit:
                    widget.onDepositPressed ??
                    () => _showDepositSheet(
                      _walletAddressForChain(_selectedChain),
                      networkLabel: _selectedChain.networkLabel,
                    ),
                onWithdraw:
                    widget.onWithdrawPressed ??
                    () {
                      _openWithdrawPage(
                        assets: selectedAssets,
                        walletAddress: _walletAddressForChain(_selectedChain),
                        onSubmitted: widget.onWithdrawSubmitted,
                      );
                    },
                onAssetTap: (DexAsset asset) {
                  _openWithdrawPage(
                    assets: selectedAssets,
                    selectedAsset: asset,
                    walletAddress: _walletAddressForChain(_selectedChain),
                    onSubmitted: widget.onWithdrawSubmitted,
                  );
                },
              ),
      ),
      bottomNavigationBar: ColoredBox(
        color: Colors.white,
        child: DexMainBottomNav(
          currentIndex: widget.currentTabIndex,
          onTap: _onBottomTabTap,
        ),
      ),
    );
  }

  Future<void> _loadSelectedChain(
    _WalletChain chain, {
    required bool showLoading,
  }) async {
    await ref
        .read(dexAssetsNotifierProvider.notifier)
        .loadAssets(
          chainKey: chain.chainKey,
          walletAddress: _walletAddressForChain(chain),
          showLoading: showLoading,
        );
  }

  Future<void> _refreshSelectedChainSilently() async {
    if (!mounted || !widget.loadOnInit || widget.showWalletActions) {
      return;
    }
    await _loadSelectedChain(_selectedChain, showLoading: false);
  }

  Future<void> _openWalletSettings() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return WalletSettingsPage(
            verificationGate: ref.read(walletVerificationGateProvider),
            onDeleteWallet: widget.onDeleteWallet,
          );
        },
      ),
    );
  }

  void _startAutoRefreshTimer() {
    _stopAutoRefreshTimer();
    _autoRefreshTimer = Timer.periodic(_autoRefreshInterval, (_) {
      unawaited(_refreshSelectedChainSilently());
    });
  }

  void _stopAutoRefreshTimer() {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = null;
  }

  void _handleAuthLifecycleChanged() {
    final DexAuthLifecycleStatus next = _authLifecycle.status;
    final DexAuthLifecycleStatus previous = _lastAuthStatus;
    _lastAuthStatus = next;

    if (next.blocksBackgroundRefresh) {
      _stopAutoRefreshTimer();
      return;
    }

    if (!widget.loadOnInit || widget.showWalletActions) {
      return;
    }

    if (_autoRefreshTimer == null) {
      _startAutoRefreshTimer();
    }
    if (previous == DexAuthLifecycleStatus.expired) {
      unawaited(_refreshSelectedChainSilently());
    }
  }

  void _showCreateWalletSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return _CreateWalletSheet(
          mnemonicGenerator: widget.mnemonicGenerator,
          onMnemonicConfirmed: widget.onMnemonicConfirmed,
          verificationGate: ref.read(walletVerificationGateProvider),
        );
      },
    );
  }

  void _showImportWalletSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return _ImportWalletSheet(
          onMnemonicConfirmed: widget.onMnemonicConfirmed,
          verificationGate: ref.read(walletVerificationGateProvider),
        );
      },
    );
  }

  void _showCustomerSupportSheet() {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _CustomerSupportSheet(),
    );
  }

  void _showDepositSheet(
    String? walletAddress, {
    required String networkLabel,
  }) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return _DepositSheet(
          walletAddress: walletAddress,
          networkLabel: networkLabel,
        );
      },
    );
  }

  Future<void> _openWithdrawPage({
    required List<DexAsset> assets,
    required String? walletAddress,
    required Future<String> Function(DexWithdrawRequest request)? onSubmitted,
    DexAsset? selectedAsset,
  }) async {
    if (assets.isEmpty) {
      DexToast.show(context, context.dexL10n.noAssetAvailable);
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return DexWithdrawPage(
            assets: assets,
            selectedAsset: selectedAsset,
            walletAddress: walletAddress,
            onSubmitted: onSubmitted,
            verificationGate: ref.read(walletVerificationGateProvider),
          );
        },
      ),
    );
  }

  void _onBottomTabTap(int index) {
    if (index == widget.currentTabIndex) {
      return;
    }
    final ValueChanged<int>? onBottomTabSelected = widget.onBottomTabSelected;
    if (onBottomTabSelected != null) {
      onBottomTabSelected(index);
      return;
    }
    final VoidCallback? onOpenSearch = widget.onOpenSearch;
    if (onOpenSearch != null) {
      onOpenSearch();
      return;
    }
    DexToast.show(context, context.dexL10n.tabActionUnavailable);
  }
}

class _WalletOnboardingView extends StatefulWidget {
  const _WalletOnboardingView({
    required this.onCreateWallet,
    required this.onImportWallet,
    required this.onOpenCustomerSupport,
    this.onSwitchToExchange,
    this.onOpenUserAgreement,
    this.onOpenPrivacyPolicy,
  });

  final VoidCallback onCreateWallet;
  final VoidCallback onImportWallet;
  final VoidCallback onOpenCustomerSupport;
  final VoidCallback? onSwitchToExchange;
  final VoidCallback? onOpenUserAgreement;
  final VoidCallback? onOpenPrivacyPolicy;

  @override
  State<_WalletOnboardingView> createState() => _WalletOnboardingViewState();
}

class _WalletOnboardingViewState extends State<_WalletOnboardingView> {
  final WalletAgreementRepository _walletAgreementRepository =
      WalletAgreementRepository();

  bool _isAgreementAccepted = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadStoredAgreement());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final TextStyle agreementStyle =
        textTheme.bodySmall?.copyWith(
          color: const Color(0xFF71717A),
          height: 1.35,
        ) ??
        const TextStyle(fontSize: 12, color: Color(0xFF71717A), height: 1.35);
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: _OnboardingTopBar(
            onOpenCustomerSupport: widget.onOpenCustomerSupport,
            onSwitchToExchange: widget.onSwitchToExchange,
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool compact = constraints.maxHeight < 620;
              final double heroHeight = compact
                  ? min(320, constraints.maxHeight * 0.48)
                  : min(430, constraints.maxHeight * 0.58);

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      SizedBox(height: compact ? 10 : 18),
                      _WalletOnboardingHero(height: heroHeight),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          16,
                          compact ? 18 : 26,
                          16,
                          0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            _OnboardingPrimaryButton(
                              label: l10n.createWallet,
                              onPressed: _handleCreateWallet,
                            ),
                            const SizedBox(height: 14),
                            _OnboardingSecondaryButton(
                              label: l10n.importWallet,
                              onPressed: _handleImportWallet,
                            ),
                            SizedBox(height: compact ? 18 : 24),
                            Center(
                              child: Material(
                                color: Colors.transparent,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: _AgreementCheckbox(
                                          key: const ValueKey<String>(
                                            'wallet_agreement_checkbox',
                                          ),
                                          value: _isAgreementAccepted,
                                          onChanged: _onAgreementChanged,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: _AgreementSentence(
                                          baseStyle: agreementStyle,
                                          onToggleAgreement:
                                              _toggleAgreementAccepted,
                                          onOpenUserAgreement: () =>
                                              _openAgreementPage(
                                                title: l10n
                                                    .walletAgreementUserAgreement,
                                                url: _userAgreementUrl,
                                                fallback:
                                                    widget.onOpenUserAgreement,
                                              ),
                                          onOpenPrivacyPolicy: () =>
                                              _openAgreementPage(
                                                title: l10n
                                                    .walletAgreementPrivacyPolicy,
                                                url: _privacyPolicyUrl,
                                                fallback:
                                                    widget.onOpenPrivacyPolicy,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _toggleAgreementAccepted() {
    unawaited(_onAgreementChanged(!_isAgreementAccepted));
  }

  Future<void> _loadStoredAgreement() async {
    final bool accepted = await _walletAgreementRepository.hasAccepted();
    if (!mounted) {
      return;
    }
    setState(() {
      _isAgreementAccepted = accepted;
    });
  }

  Future<void> _onAgreementChanged(bool? value) async {
    final bool accepted = value ?? false;
    setState(() {
      _isAgreementAccepted = accepted;
    });
    await _walletAgreementRepository.setAccepted(accepted);
  }

  void _handleCreateWallet() {
    if (!_ensureAgreementAccepted()) {
      return;
    }
    widget.onCreateWallet();
  }

  void _handleImportWallet() {
    if (!_ensureAgreementAccepted()) {
      return;
    }
    widget.onImportWallet();
  }

  bool _ensureAgreementAccepted() {
    if (_isAgreementAccepted) {
      return true;
    }
    DexToast.show(context, context.dexL10n.walletAgreementRequired);
    return false;
  }

  void _openAgreementPage({
    required String title,
    required String url,
    required VoidCallback? fallback,
  }) {
    if (fallback != null) {
      fallback();
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return _AgreementWebViewPage(title: title, url: url);
        },
      ),
    );
  }
}

class _WalletOnboardingHero extends StatelessWidget {
  const _WalletOnboardingHero({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const ColoredBox(color: Color(0xFFF6F8F3)),
          const CustomPaint(painter: _WalletOnboardingHeroPainter()),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  Colors.white.withValues(alpha: 0.02),
                  Colors.white.withValues(alpha: 0.10),
                  Colors.white.withValues(alpha: 0.88),
                  Colors.white,
                ],
                stops: const <double>[0, 0.58, 0.86, 1],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.walletOnboardingTitle,
                  style:
                      Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.black,
                        fontSize: 34,
                        height: 1.08,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                      ) ??
                      const TextStyle(
                        color: Colors.black,
                        fontSize: 34,
                        height: 1.08,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.walletOnboardingSubtitle,
                  style:
                      Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF9CA3AF),
                        fontSize: 17,
                        height: 1.25,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ) ??
                      const TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 17,
                        height: 1.25,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WalletOnboardingHeroPainter extends CustomPainter {
  const _WalletOnboardingHeroPainter();

  @override
  void paint(Canvas canvas, Size size) {
    _paintPixelGrid(canvas, size);
  }

  void _paintPixelGrid(Canvas canvas, Size size) {
    const double step = 8;
    const double square = 4;
    final Paint paint = Paint();

    for (double y = 0; y < size.height; y += step) {
      final double verticalFade = 1 - (y / size.height).clamp(0, 1);
      for (double x = 0; x < size.width; x += step) {
        final double dx = (x - size.width * 0.58).abs() / size.width;
        final double density = (0.22 + dx * 0.38 + verticalFade * 0.20).clamp(
          0,
          0.52,
        );
        paint.color = const Color(0xFF111827).withValues(alpha: density * 0.32);
        canvas.drawRect(Rect.fromLTWH(x, y, square, square), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _OnboardingPrimaryButton extends StatelessWidget {
  const _OnboardingPrimaryButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(44),
        backgroundColor: DexColors.buttonBrandBackground,
        foregroundColor: Colors.white,
        elevation: 0,
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
        ),
        shape: const StadiumBorder(),
      ),
      child: Text(label),
    );
  }
}

class _OnboardingSecondaryButton extends StatelessWidget {
  const _OnboardingSecondaryButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(44),
        backgroundColor: DexColors.buttonPrimaryBackground,
        foregroundColor: Colors.white,
        elevation: 0,
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
        ),
        shape: const StadiumBorder(),
      ),
      child: Text(label),
    );
  }
}

class _AgreementSentence extends StatelessWidget {
  const _AgreementSentence({
    required this.baseStyle,
    required this.onToggleAgreement,
    required this.onOpenUserAgreement,
    required this.onOpenPrivacyPolicy,
  });

  final TextStyle baseStyle;
  final VoidCallback onToggleAgreement;
  final VoidCallback onOpenUserAgreement;
  final VoidCallback onOpenPrivacyPolicy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;

    return Wrap(
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        _AgreementPlainText(
          text: l10n.walletAgreementPrefix,
          style: baseStyle,
          onTap: onToggleAgreement,
        ),
        _AgreementLinkText(
          label: l10n.walletAgreementUserAgreement,
          style: baseStyle,
          onTap: onOpenUserAgreement,
        ),
        _AgreementPlainText(
          text: l10n.walletAgreementAnd,
          style: baseStyle,
          onTap: onToggleAgreement,
        ),
        _AgreementLinkText(
          label: l10n.walletAgreementPrivacyPolicy,
          style: baseStyle,
          onTap: onOpenPrivacyPolicy,
        ),
        _AgreementPlainText(
          text: l10n.walletAgreementSuffix,
          style: baseStyle,
          onTap: onToggleAgreement,
        ),
      ],
    );
  }
}

class _AgreementCheckbox extends StatelessWidget {
  const _AgreementCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!value),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 120),
            child: value
                ? KeyedSubtree(
                    key: const ValueKey<String>('agreement_checked'),
                    child: AppImage.svg(
                      'checkbox_selected.svg',
                      width: 16,
                      height: 16,
                      fit: BoxFit.contain,
                      color: DexColors.checkboxSelectedBackground,
                    ),
                  )
                : Container(
                    key: const ValueKey<String>('agreement_unchecked'),
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: DexColors.checkboxBorder,
                        width: 1.4,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _AgreementPlainText extends StatelessWidget {
  const _AgreementPlainText({
    required this.text,
    required this.style,
    required this.onTap,
  });

  final String text;
  final TextStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Text(text, style: style),
    );
  }
}

class _AgreementLinkText extends StatelessWidget {
  const _AgreementLinkText({
    required this.label,
    required this.style,
    required this.onTap,
  });

  final String label;
  final TextStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextStyle linkStyle = style.copyWith(
      color: const Color(0xFF111111),
      fontWeight: FontWeight.w500,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Text(label, style: linkStyle),
    );
  }
}

class _AgreementWebViewPage extends StatelessWidget {
  const _AgreementWebViewPage({required this.title, required this.url});

  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DexBackAppBar(title: title),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(url)),
        initialSettings: InAppWebViewSettings(
          javaScriptEnabled: true,
          transparentBackground: false,
        ),
      ),
    );
  }
}

class _WalletOverviewView extends StatelessWidget {
  const _WalletOverviewView({
    required this.state,
    required this.assets,
    required this.selectedChain,
    required this.walletAddress,
    required this.onRefresh,
    required this.onRetry,
    required this.onOpenCustomerSupport,
    required this.onOpenSettings,
    this.onSwitchToExchange,
    required this.onDeposit,
    required this.onWithdraw,
    required this.onAssetTap,
  });

  final DexAssetsState state;
  final List<DexAsset> assets;
  final _WalletChain selectedChain;
  final String? walletAddress;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final VoidCallback onOpenCustomerSupport;
  final Future<void> Function() onOpenSettings;
  final VoidCallback? onSwitchToExchange;
  final VoidCallback onDeposit;
  final VoidCallback onWithdraw;
  final ValueChanged<DexAsset> onAssetTap;

  @override
  Widget build(BuildContext context) {
    final bool waitingSelectedChainAssets =
        state.status == DexAssetsStatus.success &&
        state.assets.isNotEmpty &&
        assets.isEmpty;
    final TargetPlatform platform = defaultTargetPlatform;
    final List<DexAsset> pricedAssets = assets
        .where(_canValueAsset)
        .toList(growable: false);
    final Decimal total = pricedAssets.fold(
      Decimal.zero,
      (Decimal sum, DexAsset value) => sum + _readAssetUsdValue(value),
    );
    final bool hasTotal = pricedAssets.isNotEmpty;
    final Widget scrollView = CustomScrollView(
      physics: _refreshScrollPhysics(platform),
      slivers: <Widget>[
        if (_usesCupertinoRefresh(platform))
          CupertinoSliverRefreshControl(onRefresh: onRefresh),
        SliverPadding(
          padding: const EdgeInsets.only(bottom: 24),
          sliver: SliverToBoxAdapter(
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _WalletCard(
                    total: total,
                    hasTotal: hasTotal,
                    onDeposit: onDeposit,
                    onWithdraw: onWithdraw,
                  ),
                ),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: _AssetHeader(),
                ),
                const SizedBox(height: 8),
                switch (state.status) {
                  DexAssetsStatus.idle => const _SilentLoadingState(),
                  DexAssetsStatus.loading => const _LoadingState(),
                  DexAssetsStatus.failure => _ErrorState(
                    message: state.message ?? context.dexL10n.failedLoadAssets,
                    onRetry: onRetry,
                  ),
                  DexAssetsStatus.success =>
                    waitingSelectedChainAssets
                        ? const _SilentLoadingState()
                        : assets.isEmpty
                        ? _EmptyAssetsState(chain: selectedChain)
                        : _AssetList(assets: assets, onAssetTap: onAssetTap),
                },
              ],
            ),
          ),
        ),
      ],
    );
    final Widget refreshableBody = _usesCupertinoRefresh(platform)
        ? scrollView
        : RefreshIndicator.adaptive(onRefresh: onRefresh, child: scrollView);

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: _WalletTopBar(
            onOpenCustomerSupport: onOpenCustomerSupport,
            onOpenSettings: onOpenSettings,
            onSwitchToExchange: onSwitchToExchange,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(child: refreshableBody),
      ],
    );
  }

  bool _usesCupertinoRefresh(TargetPlatform platform) {
    return switch (platform) {
      TargetPlatform.iOS || TargetPlatform.macOS => true,
      _ => false,
    };
  }

  ScrollPhysics _refreshScrollPhysics(TargetPlatform platform) {
    if (_usesCupertinoRefresh(platform)) {
      return const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      );
    }
    return const AlwaysScrollableScrollPhysics(parent: ClampingScrollPhysics());
  }
}

class _OnboardingTopBar extends StatelessWidget {
  const _OnboardingTopBar({
    required this.onOpenCustomerSupport,
    this.onSwitchToExchange,
  });

  final VoidCallback onOpenCustomerSupport;
  final VoidCallback? onSwitchToExchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return Row(
      children: <Widget>[
        _WalletChip(label: l10n.wallet, onTap: onSwitchToExchange),
        const Spacer(),
        _TopBarActionButton(
          semanticLabel: l10n.contactCustomerService,
          onPressed: onOpenCustomerSupport,
          icon: AppImage.svg(
            'customer_support.svg',
            width: 22,
            height: 22,
            fit: BoxFit.contain,
            color: DexColors.iconPrimary,
          ),
        ),
        const SizedBox(width: 2),
        _TopBarActionButton(
          semanticLabel: l10n.walletSettings,
          onPressed: () {},
          onHoldCompleted: () => _enableReleaseDebugConsole(context),
          holdDuration: _debugConsoleUnlockHoldDuration,
          icon: const Icon(
            Icons.settings_outlined,
            size: 22,
            color: DexColors.iconPrimary,
          ),
        ),
      ],
    );
  }
}

class _WalletTopBar extends StatelessWidget {
  const _WalletTopBar({
    required this.onOpenCustomerSupport,
    required this.onOpenSettings,
    this.onSwitchToExchange,
  });

  final VoidCallback onOpenCustomerSupport;
  final Future<void> Function() onOpenSettings;
  final VoidCallback? onSwitchToExchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return Row(
      children: <Widget>[
        _WalletChip(label: l10n.wallet, onTap: onSwitchToExchange),
        const Spacer(),
        _TopBarActionButton(
          semanticLabel: l10n.contactCustomerService,
          onPressed: onOpenCustomerSupport,
          icon: AppImage.svg(
            'customer_support.svg',
            width: 22,
            height: 22,
            fit: BoxFit.contain,
            color: DexColors.iconPrimary,
          ),
        ),
        const SizedBox(width: 2),
        _TopBarActionButton(
          semanticLabel: l10n.walletSettings,
          onPressed: onOpenSettings,
          onHoldCompleted: () => _enableReleaseDebugConsole(context),
          holdDuration: _debugConsoleUnlockHoldDuration,
          icon: const Icon(
            Icons.settings_outlined,
            size: 22,
            color: DexColors.iconPrimary,
          ),
        ),
      ],
    );
  }
}

class _TopBarActionButton extends StatefulWidget {
  const _TopBarActionButton({
    required this.icon,
    required this.onPressed,
    this.semanticLabel,
    this.onHoldCompleted,
    this.holdDuration,
  });

  final Widget icon;
  final VoidCallback onPressed;
  final String? semanticLabel;
  final VoidCallback? onHoldCompleted;
  final Duration? holdDuration;

  @override
  State<_TopBarActionButton> createState() => _TopBarActionButtonState();
}

class _TopBarActionButtonState extends State<_TopBarActionButton> {
  Timer? _holdTimer;
  bool _holdCompleted = false;

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails _) {
    final VoidCallback? onHoldCompleted = widget.onHoldCompleted;
    final Duration? holdDuration = widget.holdDuration;
    if (onHoldCompleted == null || holdDuration == null) {
      return;
    }

    _holdCompleted = false;
    _holdTimer?.cancel();
    _holdTimer = Timer(holdDuration, () {
      if (!mounted) {
        return;
      }
      _holdCompleted = true;
      onHoldCompleted();
    });
  }

  void _handleTapUp(TapUpDetails _) {
    _holdTimer?.cancel();
    _holdTimer = null;
    if (_holdCompleted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _holdCompleted = false;
        }
      });
    }
  }

  void _handleTapCancel() {
    _holdTimer?.cancel();
    _holdTimer = null;
    _holdCompleted = false;
  }

  void _handleTap() {
    if (_holdCompleted) {
      _holdCompleted = false;
      return;
    }
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 44,
      child: Semantics(
        label: widget.semanticLabel,
        button: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkResponse(
            containedInkWell: true,
            customBorder: const CircleBorder(),
            onTap: _handleTap,
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            child: Center(child: ExcludeSemantics(child: widget.icon)),
          ),
        ),
      ),
    );
  }
}

class _CustomerSupportSheet extends StatelessWidget {
  const _CustomerSupportSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Text(
            l10n.contactCustomerService,
            style:
                textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF18181B),
                ) ??
                const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF18181B),
                ),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.contactCustomerServiceDescription(_customerSupportEmail),
            style:
                textTheme.bodyMedium?.copyWith(
                  height: 1.55,
                  color: const Color(0xFF70707B),
                ) ??
                const TextStyle(
                  fontSize: 14,
                  height: 1.55,
                  color: Color(0xFF70707B),
                ),
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 54),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE6E8F0)),
            ),
            child: Row(
              children: <Widget>[
                const Expanded(
                  child: SelectableText(
                    _customerSupportEmail,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF18181B),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _BottomSheetPrimaryButton(
            label: l10n.copySupportEmail,
            onPressed: () => _copyCustomerSupportEmail(context),
          ),
        ],
      ),
    );
  }

  Future<void> _copyCustomerSupportEmail(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: _customerSupportEmail));
    if (!context.mounted) {
      return;
    }
    DexToast.show(context, context.dexL10n.supportEmailCopied);
  }
}

class _WalletChip extends StatelessWidget {
  const _WalletChip({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget chip = _buildChip();
    final VoidCallback? onTap = this.onTap;
    if (onTap == null) {
      return chip;
    }

    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(height: 44, child: Center(child: chip)),
      ),
    );
  }

  Widget _buildChip() {
    return Container(
      height: 26,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFF4F4F5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              height: 1,
              fontWeight: FontWeight.w500,
              color: Color(0xFF18181B),
            ),
          ),
          const SizedBox(width: 8),
          const _WalletChipArrow(),
        ],
      ),
    );
  }
}

class _WalletChipArrow extends StatelessWidget {
  const _WalletChipArrow();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(8, 5),
      painter: _WalletChipArrowPainter(),
    );
  }
}

class _WalletChipArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFF1F1F1F)
      ..style = PaintingStyle.fill;
    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EmptyAssetsState extends StatelessWidget {
  const _EmptyAssetsState({required this.chain});

  final _WalletChain chain;

  @override
  Widget build(BuildContext context) {
    final String message = switch (chain) {
      _WalletChain.hsk => context.dexL10n.noHskAssetsYet,
    };

    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 13, color: Color(0xFFA0A0AB)),
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({
    required this.total,
    required this.hasTotal,
    required this.onDeposit,
    required this.onWithdraw,
  });

  final Decimal total;
  final bool hasTotal;
  final VoidCallback onDeposit;
  final VoidCallback onWithdraw;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE9E9EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            context.dexL10n.selfCustodialWallet,
            style: TextStyle(fontSize: 14, color: Color(0xFF70707B)),
          ),
          const SizedBox(height: 2),
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Color(0xFF18181B)),
              children: <InlineSpan>[
                TextSpan(
                  text: hasTotal
                      ? DexNumberFormatters.withThousands(total)
                      : '-',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const TextSpan(
                  text: ' USD',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton(
                  onPressed: onDeposit,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(42),
                    backgroundColor: DexColors.buttonPrimaryBackground,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(context.dexL10n.deposit),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: onWithdraw,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(42),
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Colors.black),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(context.dexL10n.withdraw),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AssetHeader extends StatelessWidget {
  const _AssetHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            context.dexL10n.name,
            style: TextStyle(fontSize: 12, color: Color(0xFFA0A0AB)),
          ),
        ),
        Expanded(
          child: Text(
            context.dexL10n.amount,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 12, color: Color(0xFFA0A0AB)),
          ),
        ),
      ],
    );
  }
}

class _AssetList extends StatelessWidget {
  const _AssetList({required this.assets, required this.onAssetTap});

  final List<DexAsset> assets;
  final ValueChanged<DexAsset> onAssetTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: assets.length,
      separatorBuilder: (BuildContext context, int index) {
        return const SizedBox(height: 2);
      },
      itemBuilder: (BuildContext context, int index) {
        final DexAsset asset = assets[index];
        return _AssetRow(asset: asset, onTap: () => onAssetTap(asset));
      },
    );
  }
}

class _AssetRow extends StatelessWidget {
  const _AssetRow({required this.asset, required this.onTap});

  final DexAsset asset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String symbol = asset.symbol.isEmpty ? '?' : asset.symbol;
    final Decimal balance = _readAssetBalance(asset);
    final String usdValueText = _canValueAsset(asset)
        ? DexNumberFormatters.usd(_readAssetUsdValue(asset))
        : '-';

    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.transparent,
                      child: _AssetAvatar(
                        symbol: symbol,
                        contractAddress: asset.contractAddress,
                        iconUrl: asset.iconUrl,
                        chainKey: asset.chainKey,
                        isNative: asset.isNative,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        symbol,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF18181B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      DexNumberFormatters.withThousandsFloor(
                        balance,
                        fractionDigits: dexAmountPrecisionDecimalDigits,
                        trimTrailingZeros: true,
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF18181B),
                      ),
                    ),
                    Text(
                      usdValueText,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFA0A0AB),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AssetAvatar extends StatelessWidget {
  const _AssetAvatar({
    required this.symbol,
    required this.contractAddress,
    required this.iconUrl,
    required this.chainKey,
    required this.isNative,
  });

  final String symbol;
  final String? contractAddress;
  final String? iconUrl;
  final String chainKey;
  final bool isNative;

  @override
  Widget build(BuildContext context) {
    final String placeholderText = _placeholderText(symbol);
    final Widget? localTokenIcon = _buildLocalTokenIcon();
    if (localTokenIcon != null) {
      return localTokenIcon;
    }
    final Widget? localNativeIcon = _buildLocalNativeIcon();
    if (localNativeIcon != null) {
      return localNativeIcon;
    }
    final String? normalizedIconUrl = _normalizeIconUrl(iconUrl);
    if (normalizedIconUrl == null) {
      return _FallbackAssetAvatar(text: placeholderText);
    }

    return SizedBox(
      width: 20,
      height: 20,
      child: ClipOval(
        child: AppImage.network(
          normalizedIconUrl,
          width: 20,
          height: 20,
          fit: BoxFit.cover,
          placeholder: _AssetAvatarPlaceholder(),
          errorWidget: _FallbackAssetAvatar(text: placeholderText),
        ),
      ),
    );
  }

  static String _placeholderText(String symbol) {
    final String normalized = symbol.trim();
    if (normalized.isEmpty) {
      return '?';
    }
    return normalized.substring(0, 1).toUpperCase();
  }

  Widget? _buildLocalTokenIcon() {
    final String? tokenAssetPath = switch ((
      chainKey,
      contractAddress?.trim().toLowerCase(),
    )) {
      (DexAssetChainKeys.hskMainnet, _hskUsdtContractAddress) =>
        'assets/images/usdt.png',
      (DexAssetChainKeys.hskMainnet, _hskUsdcContractAddress) =>
        'assets/images/usdc.png',
      (DexAssetChainKeys.hskMainnet, _hskWbtcContractAddress) =>
        'assets/svgs/btc.svg',
      (DexAssetChainKeys.hskMainnet, _hskWethContractAddress) =>
        'assets/svgs/eth.svg',
      (DexAssetChainKeys.hskMainnet, _hskWhskContractAddress) =>
        'assets/images/hsk.webp',
      _ => null,
    };
    final String? assetPath = tokenAssetPath;
    if (assetPath == null) {
      return null;
    }
    return SizedBox(
      width: 20,
      height: 20,
      child: ClipOval(
        child: AppImage.packageAsset(
          assetPath,
          width: 20,
          height: 20,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget? _buildLocalNativeIcon() {
    if (!isNative) {
      return null;
    }
    return switch (chainKey) {
      DexAssetChainKeys.ethereumMainnet => SizedBox(
        width: 20,
        height: 20,
        child: ClipOval(
          child: AppImage.packageAsset(
            'assets/svgs/eth.svg',
            width: 20,
            height: 20,
            fit: BoxFit.cover,
          ),
        ),
      ),
      DexAssetChainKeys.hskMainnet => SizedBox(
        width: 20,
        height: 20,
        child: ClipOval(
          child: AppImage.asset(
            'hsk.webp',
            width: 20,
            height: 20,
            fit: BoxFit.cover,
          ),
        ),
      ),
      _ => null,
    };
  }

  static String? _normalizeIconUrl(String? iconUrl) {
    return AppImage.normalizeNetworkUrl(iconUrl);
  }
}

class _AssetAvatarPlaceholder extends StatelessWidget {
  const _AssetAvatarPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(color: const Color(0xFFF4F5F8));
  }
}

class _FallbackAssetAvatar extends StatelessWidget {
  const _FallbackAssetAvatar({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: const BoxDecoration(
        color: Color(0xFFFFA62B),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 32),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _SilentLoadingState extends StatelessWidget {
  const _SilentLoadingState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Center(
        child: Text(
          context.dexL10n.loadingAssets,
          style: const TextStyle(fontSize: 13, color: Color(0xFFA0A0AB)),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: <Widget>[
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onRetry,
            child: Text(context.dexL10n.retry),
          ),
        ],
      ),
    );
  }
}

class _DepositSheet extends StatelessWidget {
  const _DepositSheet({
    required this.walletAddress,
    required this.networkLabel,
  });

  final String? walletAddress;
  final String networkLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    final String address = _displayAddress(context, walletAddress);
    final bool hasAddress = _hasAddress(walletAddress);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Text(
            l10n.deposit,
            style: TextStyle(
              fontSize: 28,
              height: 34 / 28,
              fontWeight: FontWeight.w700,
              color: Color(0xFF18181B),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F6F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.info_outline_rounded,
                  size: 16,
                  color: Color(0xFF70707B),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.onlySendAssetsOnNetworkToAddress(networkLabel),
                    style: const TextStyle(
                      fontSize: 12,
                      height: 18 / 12,
                      color: Color(0xFF70707B),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              width: 184,
              height: 184,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE4E4E7)),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: hasAddress
                  ? QrImageView(
                      data: address,
                      version: QrVersions.auto,
                      padding: EdgeInsets.zero,
                      size: 156,
                      backgroundColor: Colors.white,
                    )
                  : const Icon(
                      Icons.qr_code_2_rounded,
                      size: 72,
                      color: Color(0xFFA0A0AB),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: SelectableText(
              address,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                height: 18 / 12,
                fontWeight: hasAddress ? FontWeight.w500 : FontWeight.w400,
                color: hasAddress
                    ? const Color(0xFF18181B)
                    : const Color(0xFFA0A0AB),
              ),
            ),
          ),
          const SizedBox(height: 18),
          _BottomSheetPrimaryButton(
            label: l10n.copyAddress,
            onPressed: hasAddress ? () => _copyAddress(context, address) : null,
          ),
        ],
      ),
    );
  }

  String _displayAddress(BuildContext context, String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return context.dexL10n.walletAddressUnavailable;
    }
    return text;
  }

  bool _hasAddress(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  Future<void> _copyAddress(BuildContext context, String address) async {
    await Clipboard.setData(ClipboardData(text: address));
    if (!context.mounted) {
      return;
    }
    DexToast.show(context, context.dexL10n.addressCopied);
  }
}

class _BottomSheetPrimaryButton extends StatelessWidget {
  const _BottomSheetPrimaryButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          backgroundColor: DexColors.buttonPrimaryBackground,
          foregroundColor: Colors.white,
          disabledBackgroundColor: DexColors.buttonDisabledBackground,
          disabledForegroundColor: const Color(0xFF999999),
          shape: const StadiumBorder(),
        ),
        child: Text(label),
      ),
    );
  }
}

class _CreateWalletSheet extends StatefulWidget {
  const _CreateWalletSheet({
    required this.verificationGate,
    this.onMnemonicConfirmed,
    this.mnemonicGenerator,
  });

  final WalletVerificationGate verificationGate;
  final Future<void> Function(String mnemonic)? onMnemonicConfirmed;
  final String Function()? mnemonicGenerator;

  @override
  State<_CreateWalletSheet> createState() => _CreateWalletSheetState();
}

class _CreateWalletSheetState extends State<_CreateWalletSheet> {
  late final Future<_WalletDraft> _draftFuture;

  @override
  void initState() {
    super.initState();
    _draftFuture = _createDraft();
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets insets = MediaQuery.viewInsetsOf(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 24 + insets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Text(
            context.dexL10n.createWallet,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          FutureBuilder<_WalletDraft>(
            future: _draftFuture,
            builder: (BuildContext context, AsyncSnapshot<_WalletDraft> snap) {
              if (!snap.hasData) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final _WalletDraft draft = snap.requireData;
              return _WalletDetails(
                draft: draft,
                onMnemonicConfirmed: widget.onMnemonicConfirmed,
                verificationGate: widget.verificationGate,
              );
            },
          ),
        ],
      ),
    );
  }

  Future<_WalletDraft> _createDraft() async {
    final String mnemonic =
        widget.mnemonicGenerator?.call() ?? generateMnemonic();
    return _WalletDraft(mnemonic: mnemonic);
  }
}

class _WalletDraft {
  const _WalletDraft({required this.mnemonic});

  final String mnemonic;
}

class _WalletDetails extends StatefulWidget {
  const _WalletDetails({
    required this.draft,
    required this.onMnemonicConfirmed,
    required this.verificationGate,
  });

  final _WalletDraft draft;
  final Future<void> Function(String mnemonic)? onMnemonicConfirmed;
  final WalletVerificationGate verificationGate;

  @override
  State<_WalletDetails> createState() => _WalletDetailsState();
}

class _WalletDetailsState extends State<_WalletDetails> {
  static const int _verifyWordCount = 3;

  bool _isSubmitting = false;
  bool _showVerifyStep = false;
  String? _verifyError;
  int? _invalidVerifyInputIndex;
  late final List<String> _words;
  late final List<int> _verifyIndexes;
  late final List<TextEditingController> _verifyControllers;
  late final List<FocusNode> _verifyFocusNodes;

  @override
  void initState() {
    super.initState();
    _words = _mnemonicWords(widget.draft.mnemonic);
    _verifyIndexes = _pickVerifyIndexes(total: _words.length);
    _verifyControllers = List<TextEditingController>.generate(
      _verifyIndexes.length,
      (_) => TextEditingController(),
    );
    _verifyFocusNodes = List<FocusNode>.generate(
      _verifyIndexes.length,
      (_) => FocusNode(),
    );
  }

  @override
  void dispose() {
    for (final TextEditingController controller in _verifyControllers) {
      controller.dispose();
    }
    for (final FocusNode focusNode in _verifyFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return _showVerifyStep
        ? _buildVerifyStep(context, textTheme)
        : _buildReviewStep(context, textTheme);
  }

  Widget _buildReviewStep(BuildContext context, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(context.dexL10n.recoveryPhrase, style: textTheme.titleMedium),
        const SizedBox(height: 6),
        Text(
          context.dexL10n.write12WordsHint,
          style: textTheme.bodySmall?.copyWith(color: const Color(0xFF7A7A86)),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7FA),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE9E9EF)),
          ),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool useTwoColumns = constraints.maxWidth < 560;
              final int columnCount = useTwoColumns ? 2 : 3;
              return GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _words.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columnCount,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: 46,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return _MnemonicWordTile(
                    index: index + 1,
                    word: _words[index],
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7E8),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFF5DEB8)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Icon(
                Icons.warning_amber_rounded,
                size: 18,
                color: Color(0xFFB7791F),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.dexL10n.storePhraseWarning,
                  style: textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF8A5A12),
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _moveToVerifyStep,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
              backgroundColor: DexColors.buttonVerificationBackground,
              foregroundColor: Colors.white,
              shape: const StadiumBorder(),
            ),
            child: Text(context.dexL10n.continueAction),
          ),
        ),
      ],
    );
  }

  Widget _buildVerifyStep(BuildContext context, TextTheme textTheme) {
    final String indexesText = _verifyIndexes
        .map((int index) => '#${index + 1}')
        .join(', ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          context.dexL10n.verifyRecoveryPhrase,
          style: textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          context.dexL10n.verifyEnterWordsAtPositions(indexesText),
          style: textTheme.bodySmall?.copyWith(color: const Color(0xFF6B6B6B)),
        ),
        const SizedBox(height: 14),
        for (int i = 0; i < _verifyIndexes.length; i++) ...<Widget>[
          _MnemonicVerifyInput(
            wordIndex: _verifyIndexes[i] + 1,
            controller: _verifyControllers[i],
            focusNode: _verifyFocusNodes[i],
            hasError: _invalidVerifyInputIndex == i,
            textInputAction: i == _verifyIndexes.length - 1
                ? TextInputAction.done
                : TextInputAction.next,
            onChanged: (String value) => _onVerifyWordChanged(i, value),
            onSubmitted: (_) => _focusNextVerifyInput(i),
          ),
          if (i != _verifyIndexes.length - 1) const SizedBox(height: 10),
        ],
        const SizedBox(height: 10),
        SizedBox(
          height: 18,
          child: Align(
            alignment: Alignment.centerLeft,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 120),
              opacity: _verifyError == null ? 0 : 1,
              child: Text(
                _verifyError ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: const Color(0xFFD13B3B),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: _isSubmitting ? null : _backToReviewStep,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  side: const BorderSide(color: Color(0xFFD9D9E2)),
                  foregroundColor: const Color(0xFF111111),
                  shape: const StadiumBorder(),
                ),
                child: Text(context.dexL10n.back),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _onVerifyAndConfirm,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  backgroundColor: DexColors.buttonVerificationBackground,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  _isSubmitting
                      ? context.dexL10n.saving
                      : context.dexL10n.confirm,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _moveToVerifyStep() {
    for (final TextEditingController controller in _verifyControllers) {
      controller.clear();
    }
    setState(() {
      _showVerifyStep = true;
      _verifyError = null;
      _invalidVerifyInputIndex = null;
    });
  }

  void _backToReviewStep() {
    setState(() {
      _showVerifyStep = false;
      _verifyError = null;
      _invalidVerifyInputIndex = null;
    });
  }

  Future<void> _onVerifyAndConfirm() async {
    if (_verifyIndexes.isEmpty) {
      await _saveWallet();
      return;
    }
    for (int i = 0; i < _verifyIndexes.length; i++) {
      final String input = _normalizeWord(_verifyControllers[i].text);
      if (input.isEmpty) {
        _setVerifyError(
          context.dexL10n.verifyWordMissing(_verifyIndexes[i] + 1),
          invalidIndex: i,
        );
        return;
      }
      final String expected = _words[_verifyIndexes[i]];
      if (input != expected) {
        _setVerifyError(
          context.dexL10n.verifyWordIncorrect(_verifyIndexes[i] + 1),
          invalidIndex: i,
        );
        return;
      }
    }
    await _saveWallet();
  }

  void _onVerifyWordChanged(int index, String value) {
    if (_verifyError != null) {
      setState(() {
        _verifyError = null;
        if (_invalidVerifyInputIndex == index) {
          _invalidVerifyInputIndex = null;
        }
      });
    }
    final String normalized = _normalizeWord(value);
    if (normalized == value) {
      return;
    }
    _verifyControllers[index].value = TextEditingValue(
      text: normalized,
      selection: TextSelection.collapsed(offset: normalized.length),
    );
  }

  void _focusNextVerifyInput(int index) {
    if (index >= _verifyFocusNodes.length - 1) {
      _verifyFocusNodes[index].unfocus();
      return;
    }
    _verifyFocusNodes[index + 1].requestFocus();
  }

  void _setVerifyError(String message, {int? invalidIndex}) {
    if (!mounted) {
      return;
    }
    setState(() {
      _verifyError = message;
      _invalidVerifyInputIndex = invalidIndex;
    });
    if (invalidIndex != null) {
      _verifyFocusNodes[invalidIndex].requestFocus();
    }
    DexToast.show(context, message);
  }

  Future<void> _saveWallet() async {
    setState(() {
      _isSubmitting = true;
    });
    try {
      final Future<void> Function(String mnemonic)? callback =
          widget.onMnemonicConfirmed;
      if (callback == null) {
        _setVerifyError(context.dexL10n.walletSaveHandlerUnavailable);
        return;
      }

      final WalletLocalAuthResult authResult = await _verifyCreateWallet();
      if (!mounted) {
        return;
      }
      if (!authResult.isAuthenticated) {
        _setVerifyError(
          walletLocalAuthFailureMessage(context, authResult.failure),
        );
        return;
      }

      await callback(widget.draft.mnemonic);
      if (!mounted) {
        return;
      }
      Navigator.of(context).maybePop();
    } catch (_) {
      if (!mounted) {
        return;
      }
      DexToast.show(context, context.dexL10n.saveFailedRetry);
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @WalletVerificationRequired(
    WalletVerificationAction.createWallet,
    timing: WalletVerificationTiming.beforeSecretPersist,
  )
  Future<WalletLocalAuthResult> _verifyCreateWallet() {
    return widget.verificationGate.verify(
      action: WalletVerificationAction.createWallet,
      localizedReason: context.dexL10n.verifyToCreateWallet,
    );
  }

  List<int> _pickVerifyIndexes({required int total}) {
    if (total <= 0) {
      return <int>[];
    }
    final int count = min(_verifyWordCount, total);
    final Set<int> picks = <int>{};
    final Random random = Random();
    while (picks.length < count) {
      picks.add(random.nextInt(total));
    }
    final List<int> result = picks.toList(growable: false);
    result.sort();
    return result;
  }

  List<String> _mnemonicWords(String mnemonic) {
    return mnemonic
        .trim()
        .split(RegExp(r'\s+'))
        .where((String word) => word.isNotEmpty)
        .toList(growable: false);
  }

  String _normalizeWord(String value) {
    return value.trim().toLowerCase().split(RegExp(r'\s+')).join('');
  }
}

class _MnemonicVerifyInput extends StatelessWidget {
  const _MnemonicVerifyInput({
    required this.wordIndex,
    required this.controller,
    required this.focusNode,
    required this.hasError,
    required this.textInputAction,
    required this.onChanged,
    required this.onSubmitted,
  });

  final int wordIndex;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasError;
  final TextInputAction textInputAction;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          context.dexL10n.wordLabel(wordIndex),
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: const Color(0xFF6B6B6B)),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          focusNode: focusNode,
          textInputAction: textInputAction,
          textCapitalization: TextCapitalization.none,
          keyboardType: TextInputType.text,
          autocorrect: false,
          enableSuggestions: false,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          decoration: InputDecoration(
            filled: true,
            fillColor: hasError
                ? const Color(0xFFFFF2F2)
                : const Color(0xFFF4F4F6),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError ? const Color(0xFFD13B3B) : Colors.transparent,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                width: 1.2,
                color: hasError
                    ? const Color(0xFFD13B3B)
                    : const Color(0xFF8F7CFF),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MnemonicWordTile extends StatelessWidget {
  const _MnemonicWordTile({required this.index, required this.word});

  final int index;
  final String word;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE7E7EE)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 18,
            height: 18,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Color(0xFFF0F1F6),
              shape: BoxShape.circle,
            ),
            child: Text(
              '$index',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: const Color(0xFF8D8D98),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              word,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF1E1E28),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImportWalletSheet extends StatefulWidget {
  const _ImportWalletSheet({
    required this.onMnemonicConfirmed,
    required this.verificationGate,
  });

  final Future<void> Function(String mnemonic)? onMnemonicConfirmed;
  final WalletVerificationGate verificationGate;

  @override
  State<_ImportWalletSheet> createState() => _ImportWalletSheetState();
}

class _ImportWalletSheetState extends State<_ImportWalletSheet> {
  static const int _mnemonicWordCount = 12;

  late final List<TextEditingController> _wordControllers =
      List<TextEditingController>.generate(
        _mnemonicWordCount,
        (_) => TextEditingController(),
      );
  late final List<FocusNode> _wordFocusNodes = List<FocusNode>.generate(
    _mnemonicWordCount,
    (_) => FocusNode(),
  );
  bool _isSubmitting = false;
  String? _formError;

  @override
  void dispose() {
    for (final TextEditingController controller in _wordControllers) {
      controller.dispose();
    }
    for (final FocusNode focusNode in _wordFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets insets = MediaQuery.viewInsetsOf(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 24 + insets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Text(
            context.dexL10n.importWallet,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text(
            context.dexL10n.mnemonic12Words,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _mnemonicWordCount,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.3,
            ),
            itemBuilder: (BuildContext context, int index) {
              return TextField(
                controller: _wordControllers[index],
                focusNode: _wordFocusNodes[index],
                textInputAction: index == _mnemonicWordCount - 1
                    ? TextInputAction.done
                    : TextInputAction.next,
                textCapitalization: TextCapitalization.none,
                keyboardType: TextInputType.text,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: (String value) => _onWordChanged(index, value),
                onSubmitted: (_) => _moveFocusNext(index),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF4F4F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  hintText: context.dexL10n.wordPlaceholder(index + 1),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 18,
            child: Align(
              alignment: Alignment.centerLeft,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 120),
                opacity: _formError == null ? 0 : 1,
                child: Text(
                  _formError ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFFD13B3B),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _onContinuePressed,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                backgroundColor: DexColors.buttonPrimaryBackground,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              child: Text(
                _isSubmitting
                    ? context.dexL10n.importing
                    : context.dexL10n.continueAction,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onContinuePressed() async {
    final List<String> words = _normalizedWords();
    final bool hasMissingWords = words.any((String value) => value.isEmpty);
    if (hasMissingWords) {
      _setFormError(context.dexL10n.pleaseEnterAll12MnemonicWords);
      return;
    }
    final String mnemonic = words.join(' ');

    setState(() {
      _isSubmitting = true;
      _formError = null;
    });

    try {
      if (!validateMnemonic(mnemonic)) {
        _setFormError(context.dexL10n.invalidMnemonicFormat);
        return;
      }

      final WalletLocalAuthResult authResult = await _verifyImportWallet();
      if (!mounted) {
        return;
      }
      if (!authResult.isAuthenticated) {
        _setFormError(
          walletLocalAuthFailureMessage(context, authResult.failure),
        );
        return;
      }

      final Future<void> Function(String mnemonic)? callback =
          widget.onMnemonicConfirmed;
      if (callback != null) {
        await callback(mnemonic);
      }

      if (!mounted) {
        return;
      }
      Navigator.of(context).maybePop();
      DexToast.show(context, context.dexL10n.walletImported);
    } catch (_) {
      if (!mounted) {
        return;
      }
      _setFormError(context.dexL10n.importFailedRetry);
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @WalletVerificationRequired(
    WalletVerificationAction.importWallet,
    timing: WalletVerificationTiming.beforeSecretPersist,
  )
  Future<WalletLocalAuthResult> _verifyImportWallet() {
    return widget.verificationGate.verify(
      action: WalletVerificationAction.importWallet,
      localizedReason: context.dexL10n.verifyToImportWallet,
    );
  }

  void _onWordChanged(int index, String value) {
    if (_formError != null) {
      setState(() {
        _formError = null;
      });
    }
    final String normalized = value.trim().toLowerCase();
    if (normalized.contains(RegExp(r'\s+'))) {
      _applyMnemonicPhrase(normalized);
      return;
    }

    if (normalized != value) {
      _setControllerText(index, normalized);
      return;
    }
  }

  List<String> _normalizedWords() {
    return _wordControllers
        .map((TextEditingController controller) {
          return _normalizeWord(controller.text);
        })
        .toList(growable: false);
  }

  void _applyMnemonicPhrase(String phrase) {
    final List<String> words = phrase
        .split(RegExp(r'\s+'))
        .map(_normalizeWord)
        .where((String value) => value.isNotEmpty)
        .toList(growable: false);
    if (words.isEmpty) {
      return;
    }
    for (int i = 0; i < _mnemonicWordCount; i++) {
      final String word = i < words.length ? words[i] : '';
      _setControllerText(i, word);
    }
    final int nextIndex = words.length >= _mnemonicWordCount
        ? _mnemonicWordCount - 1
        : words.length;
    _wordFocusNodes[nextIndex].requestFocus();
  }

  void _setControllerText(int index, String value) {
    final TextEditingController controller = _wordControllers[index];
    controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  void _moveFocusNext(int index) {
    if (index >= _mnemonicWordCount - 1) {
      _wordFocusNodes[index].unfocus();
      return;
    }
    _wordFocusNodes[index + 1].requestFocus();
  }

  String _normalizeWord(String value) {
    return value.trim().toLowerCase().split(RegExp(r'\s+')).join('');
  }

  void _setFormError(String message) {
    if (!mounted) {
      return;
    }
    setState(() {
      _formError = message;
    });
  }
}
