import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/dex_scope.dart';
import '../../../core/logging/dex_logger.dart';
import '../../../core/result.dart';
import '../../../core/ui/dex_toast.dart';
import '../../../l10n/dex_localizations.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/dex_main_bottom_nav.dart';
import '../data/dapp_chain_filter.dart';
import '../data/dapp_link_access_guard.dart';
import '../data/dapp_model.dart';
import '../state/dapp_search_providers.dart';
import '../state/dapp_search_state.dart';
import 'dapp_browser_page.dart';

/// DApp search page with local filtering and in-app browser entry.
class DexDappSearchPage extends StatelessWidget {
  const DexDappSearchPage({
    this.wrapWithScope = true,
    this.walletAddress,
    this.currentTabIndex = 0,
    this.showBottomNav = true,
    this.onBottomTabSelected,
    this.onOpenUri,
    super.key,
  });

  final bool wrapWithScope;
  final String? walletAddress;
  final int currentTabIndex;
  final bool showBottomNav;
  final ValueChanged<int>? onBottomTabSelected;
  final Future<void> Function(Uri uri)? onOpenUri;

  @override
  Widget build(BuildContext context) {
    final Widget child = _DexDappSearchBody(
      walletAddress: walletAddress,
      currentTabIndex: currentTabIndex,
      showBottomNav: showBottomNav,
      onBottomTabSelected: onBottomTabSelected,
      onOpenUri: onOpenUri,
    );
    if (!wrapWithScope) {
      return child;
    }
    return DexScope(child: child);
  }
}

class _DexDappSearchBody extends ConsumerStatefulWidget {
  const _DexDappSearchBody({
    required this.walletAddress,
    required this.currentTabIndex,
    required this.showBottomNav,
    required this.onBottomTabSelected,
    required this.onOpenUri,
  });

  final String? walletAddress;
  final int currentTabIndex;
  final bool showBottomNav;
  final ValueChanged<int>? onBottomTabSelected;
  final Future<void> Function(Uri uri)? onOpenUri;

  @override
  ConsumerState<_DexDappSearchBody> createState() => _DexDappSearchBodyState();
}

class _DexDappSearchBodyState extends ConsumerState<_DexDappSearchBody> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    Future<void>.microtask(_loadDapps);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DexDappSearchState state = ref.watch(dexDappSearchNotifierProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: _SearchInput(
                controller: _searchController,
                onChanged: (String value) {
                  ref
                      .read(dexDappSearchNotifierProvider.notifier)
                      .updateQuery(value);
                },
                onSubmitted: _openUrlFromInput,
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: _RiskBanner(),
            ),
            Expanded(
              child: switch (state.status) {
                DexDappSearchStatus.idle || DexDappSearchStatus.loading =>
                  const Center(child: CupertinoActivityIndicator()),
                DexDappSearchStatus.failure => _SearchErrorView(
                  onRetry: _loadDapps,
                ),
                DexDappSearchStatus.success =>
                  state.filteredDapps.isEmpty
                      ? const _SearchEmptyView()
                      : _DappGrid(dapps: state.filteredDapps, onTap: _openDapp),
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? DexMainBottomNav(
              currentIndex: widget.currentTabIndex,
              onTap: _onBottomTabSelected,
            )
          : null,
    );
  }

  Future<void> _loadDapps() async {
    await ref.read(dexDappSearchNotifierProvider.notifier).loadDapps();
  }

  Future<void> _openDapp(DexDapp dapp) async {
    final Uri? uri = _tryNormalizeDappUri(dapp.url);
    if (uri == null) {
      _showBlockedLinkMessage(context.dexL10n.dappLinkVerificationFailed);
      return;
    }
    final bool allowed = await _canOpenDappUri(
      uri,
      source: _DappOpenSource.catalog,
    );
    if (!allowed || !mounted) {
      return;
    }
    await _openUri(uri);
  }

  Future<void> _openUri(Uri uri) async {
    final Future<void> Function(Uri uri)? onOpenUri = widget.onOpenUri;
    if (onOpenUri != null) {
      await onOpenUri(uri);
      return;
    }

    if (!mounted) {
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return DexDappBrowserPage(
            initialUri: uri,
            walletAddress: widget.walletAddress,
          );
        },
      ),
    );
  }

  Future<void> _openUrlFromInput(String raw) async {
    final Uri? uri = _tryNormalizeDappUri(raw);
    if (uri == null) {
      return;
    }
    final bool allowed = await _canOpenDappUri(
      uri,
      source: _DappOpenSource.manual,
    );
    if (!allowed || !mounted) {
      return;
    }
    await _openUri(uri);
  }

  Future<bool> _canOpenDappUri(
    Uri uri, {
    required _DappOpenSource source,
  }) async {
    if (!_isAllowedOpenUri(uri)) {
      _showBlockedLinkMessage(context.dexL10n.dappLinkVerificationFailed);
      return false;
    }

    final String domain = uri.host.trim().toLowerCase();
    if (domain.isEmpty) {
      _showBlockedLinkMessage(context.dexL10n.dappLinkVerificationFailed);
      return false;
    }
    if (DappChainFilter.isBlockedHost(domain)) {
      _showBlockedLinkMessage(context.dexL10n.dappLinkBlocked);
      return false;
    }

    if (source == _DappOpenSource.catalog) {
      return true;
    }

    final Result<DexDappLinkAccessDecision> result = await ref
        .read(dexDappLinkAccessGuardProvider)
        .checkDomain(domain);

    if (!mounted) {
      return false;
    }

    return result.when(
      success: (DexDappLinkAccessDecision decision) {
        return _handleDappAccessDecision(decision);
      },
      failure: (DexFailure failure) {
        DexLogger.logger('dapp').warning(
          'Failed to verify ${source.name} dapp url.',
          failure.error,
          failure.stackTrace,
        );
        _showBlockedLinkMessage(context.dexL10n.dappLinkVerificationFailed);
        return false;
      },
    );
  }

  bool _handleDappAccessDecision(DexDappLinkAccessDecision decision) {
    if (decision.isAllowed) {
      return true;
    }
    final String message = decision.reason.trim().isNotEmpty
        ? decision.reason
        : context.dexL10n.dappLinkBlocked;
    _showBlockedLinkMessage(message);
    return false;
  }

  Uri? _tryNormalizeDappUri(String raw) {
    final String value = raw.trim();
    if (value.isEmpty || value.contains(' ')) {
      return null;
    }

    final Uri? parsed = Uri.tryParse(value);
    if (parsed != null && parsed.hasScheme) {
      final String scheme = parsed.scheme.toLowerCase();
      if ((scheme == 'http' || scheme == 'https') && parsed.host.isNotEmpty) {
        return parsed;
      }
      return null;
    }

    if (!_looksLikeHost(value)) {
      return null;
    }

    final Uri? prefixed = Uri.tryParse('https://$value');
    if (prefixed == null || prefixed.host.isEmpty) {
      return null;
    }
    return prefixed;
  }

  bool _isAllowedOpenUri(Uri uri) {
    final String scheme = uri.scheme.toLowerCase();
    if (scheme == 'https') {
      return uri.host.trim().isNotEmpty;
    }
    if (scheme == 'http') {
      return kDebugMode && _isLoopbackHost(uri.host);
    }
    return false;
  }

  bool _isLoopbackHost(String host) {
    final String normalized = host.trim().toLowerCase();
    return normalized == 'localhost' ||
        normalized == '127.0.0.1' ||
        normalized == '::1' ||
        normalized == '[::1]';
  }

  bool _looksLikeHost(String value) {
    if (value.contains('.') || value == 'localhost') {
      return true;
    }
    if (value.startsWith('localhost:')) {
      return true;
    }
    return RegExp(r'^\d{1,3}(\.\d{1,3}){3}(:\d+)?$').hasMatch(value);
  }

  void _onBottomTabSelected(int index) {
    if (index == widget.currentTabIndex) {
      return;
    }
    final ValueChanged<int>? onBottomTabSelected = widget.onBottomTabSelected;
    if (onBottomTabSelected != null) {
      onBottomTabSelected(index);
      return;
    }
    Navigator.of(context).maybePop();
  }

  void _showBlockedLinkMessage(String message) {
    DexToast.show(context, message);
  }
}

enum _DappOpenSource { catalog, manual }

class _SearchInput extends StatefulWidget {
  const _SearchInput({
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  @override
  State<_SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<_SearchInput> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 1),
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: widget.controller,
          builder:
              (BuildContext context, TextEditingValue value, Widget? child) {
                final bool hasText = value.text.trim().isNotEmpty;
                return TextField(
                  controller: widget.controller,
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.go,
                  textCapitalization: TextCapitalization.none,
                  smartDashesType: SmartDashesType.disabled,
                  smartQuotesType: SmartQuotesType.disabled,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.15,
                    color: Color(0xFF18181B),
                  ),
                  strutStyle: const StrutStyle(
                    fontSize: 14,
                    height: 1.15,
                    forceStrutHeight: true,
                  ),
                  textAlignVertical: const TextAlignVertical(y: 0),
                  decoration: InputDecoration(
                    hintText: context.dexL10n.searchDapp,
                    hintStyle: const TextStyle(
                      fontSize: 14,
                      height: 1.15,
                      color: Color(0xFFA0A0AB),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(left: 15, right: 4),
                      child: Icon(
                        Icons.search,
                        size: 18,
                        color: Color(0xFFA0A0AB),
                      ),
                    ),
                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 0,
                      minHeight: 40,
                    ),
                    suffixIconConstraints: const BoxConstraints.tightFor(
                      width: 40,
                      height: 40,
                    ),
                    suffixIcon: SizedBox(
                      width: 40,
                      height: 40,
                      child: hasText
                          ? Center(
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  widget.controller.clear();
                                  widget.onChanged('');
                                },
                                child: const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: Icon(
                                    Icons.close,
                                    size: 16,
                                    color: Color(0xFFA0A0AB),
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                );
              },
        ),
      ),
    );
  }
}

class _RiskBanner extends StatelessWidget {
  const _RiskBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(
            Icons.campaign_outlined,
            color: Color(0xFFA50003),
            size: 16,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.dexL10n.dappDisclaimer,
              style: const TextStyle(fontSize: 12, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}

class _DappGrid extends StatelessWidget {
  const _DappGrid({required this.dapps, required this.onTap});

  final List<DexDapp> dapps;
  final ValueChanged<DexDapp> onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        mainAxisExtent: 92,
      ),
      itemCount: dapps.length,
      itemBuilder: (BuildContext context, int index) {
        final DexDapp dapp = dapps[index];
        return _DappTile(dapp: dapp, onTap: () => onTap(dapp));
      },
    );
  }
}

class _DappTile extends StatelessWidget {
  const _DappTile({required this.dapp, required this.onTap});

  final DexDapp dapp;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String fallbackText = dapp.name.isNotEmpty ? dapp.name[0] : '?';
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: <Widget>[
          _DappIcon(iconUrl: dapp.iconUrl, fallbackText: fallbackText),
          const SizedBox(height: 8),
          Text(
            dapp.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: Color(0xFF656565)),
          ),
        ],
      ),
    );
  }
}

class _DappIcon extends StatelessWidget {
  const _DappIcon({required this.iconUrl, required this.fallbackText});

  final String? iconUrl;
  final String fallbackText;

  @override
  Widget build(BuildContext context) {
    if (AppImage.isPackageAssetPath(iconUrl)) {
      return SizedBox(
        width: 64,
        height: 64,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AppImage.packageAsset(
            iconUrl!,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    final String? normalizedIconUrl = AppImage.normalizeNetworkUrl(iconUrl);
    if (normalizedIconUrl == null) {
      return _DappIconFallback(text: fallbackText);
    }

    return SizedBox(
      width: 64,
      height: 64,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AppImage.network(
          normalizedIconUrl,
          width: 64,
          height: 64,
          fit: BoxFit.cover,
          placeholder: const SizedBox.shrink(),
          errorWidget: _DappIconFallback(text: fallbackText),
        ),
      ),
    );
  }
}

class _DappIconFallback extends StatelessWidget {
  const _DappIconFallback({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _SearchErrorView extends StatelessWidget {
  const _SearchErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            OutlinedButton(
              onPressed: onRetry,
              child: Text(context.dexL10n.refresh),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchEmptyView extends StatelessWidget {
  const _SearchEmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        context.dexL10n.noMatchingDapp,
        style: const TextStyle(color: Color(0xFFA0A0AB)),
      ),
    );
  }
}
