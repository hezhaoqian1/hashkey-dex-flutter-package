import 'dart:async';

import 'package:flutter/material.dart';

/// Shows short user-facing feedback messages.
final class DexToast {
  const DexToast._();

  static const Duration _displayDuration = Duration(milliseconds: 2000);
  static const Duration _animationDuration = Duration(milliseconds: 180);
  static const EdgeInsets _contentPadding = EdgeInsets.symmetric(
    vertical: 15,
    horizontal: 20,
  );
  static const EdgeInsets _screenMargin = EdgeInsets.all(50);
  static const double _radius = 5;
  static const Color _backgroundColor = Color(0xE6000000);
  static const TextStyle _textStyle = TextStyle(
    color: Colors.white,
    fontSize: 15,
  );

  static OverlayEntry? _currentEntry;
  static Timer? _dismissTimer;

  static void show(BuildContext context, String message) {
    final String normalized = message.trim();
    if (normalized.isEmpty) {
      return;
    }

    final OverlayState? overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) {
      return;
    }

    _removeCurrentToast();

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _DexToastOverlay(
        message: normalized,
        animationDuration: _animationDuration,
        onDisposed: () => _handleOverlayDisposed(entry),
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);
    _dismissTimer = Timer(_displayDuration, () {
      if (_currentEntry == entry) {
        _removeCurrentToast();
      }
    });
  }

  static void dismiss() {
    _removeCurrentToast();
  }

  static void _removeCurrentToast() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    _currentEntry?.remove();
    _currentEntry = null;
  }

  static void _handleOverlayDisposed(OverlayEntry entry) {
    if (_currentEntry != entry) {
      return;
    }
    _dismissTimer?.cancel();
    _dismissTimer = null;
    _currentEntry = null;
  }
}

final class _DexToastOverlay extends StatefulWidget {
  const _DexToastOverlay({
    required this.message,
    required this.animationDuration,
    required this.onDisposed,
  });

  final String message;
  final Duration animationDuration;
  final VoidCallback onDisposed;

  @override
  State<_DexToastOverlay> createState() => _DexToastOverlayState();
}

final class _DexToastOverlayState extends State<_DexToastOverlay> {
  @override
  void dispose() {
    widget.onDisposed();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: SafeArea(
          child: Align(
            alignment: Alignment.center,
            child: TweenAnimationBuilder<double>(
              duration: widget.animationDuration,
              curve: Curves.easeOutCubic,
              tween: Tween<double>(begin: 0, end: 1),
              builder: (BuildContext context, double opacity, Widget? child) {
                return Opacity(
                  opacity: opacity,
                  child: Transform.scale(
                    scale: 0.96 + opacity * 0.04,
                    child: child,
                  ),
                );
              },
              child: Semantics(
                liveRegion: true,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    margin: DexToast._screenMargin,
                    padding: DexToast._contentPadding,
                    decoration: BoxDecoration(
                      color: DexToast._backgroundColor,
                      borderRadius: BorderRadius.circular(DexToast._radius),
                    ),
                    child: Text(
                      widget.message,
                      textAlign: TextAlign.center,
                      style: DexToast._textStyle,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
