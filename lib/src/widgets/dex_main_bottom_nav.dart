import 'package:flutter/material.dart';

import '../l10n/dex_localizations.dart';
import 'app_image.dart';

/// Shared bottom navigation used by Home and Wallet tabs.
class DexMainBottomNav extends StatelessWidget {
  const DexMainBottomNav({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  static const int _homeTabIndex = 0;
  static const int _walletTabIndex = 1;

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final int currentVisualIndex = _visualIndexForTabIndex(currentIndex);
    return Theme(
      data: Theme.of(context).copyWith(
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentVisualIndex,
        onTap: (int visualIndex) {
          onTap(_tabIndexForVisualIndex(visualIndex));
        },
        enableFeedback: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: const Color(0xFF18181B),
        unselectedItemColor: const Color(0xFFA0A0AB),
        showUnselectedLabels: true,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: _BottomTabIcon(
              fileName: 'wallet.svg',
              selected: currentVisualIndex == 0,
            ),
            activeIcon: const _BottomTabIcon(
              fileName: 'wallet.svg',
              selected: true,
            ),
            label: context.dexL10n.wallet,
          ),
          BottomNavigationBarItem(
            icon: _BottomTabIcon(
              fileName: 'home.svg',
              selected: currentVisualIndex == 1,
            ),
            activeIcon: const _BottomTabIcon(
              fileName: 'home.svg',
              selected: true,
            ),
            label: context.dexL10n.home,
          ),
        ],
      ),
    );
  }

  int _visualIndexForTabIndex(int tabIndex) {
    return tabIndex == _walletTabIndex ? 0 : 1;
  }

  int _tabIndexForVisualIndex(int visualIndex) {
    return visualIndex == 0 ? _walletTabIndex : _homeTabIndex;
  }
}

class _BottomTabIcon extends StatelessWidget {
  const _BottomTabIcon({required this.fileName, required this.selected});

  final String fileName;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: Center(
        child: AppImage.svg(
          fileName,
          fit: BoxFit.contain,
          color: selected ? const Color(0xFF18181B) : const Color(0xFFA0A0AB),
        ),
      ),
    );
  }
}
