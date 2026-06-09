import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/auth/wallet_local_auth_messages.dart';
import '../../../core/auth/wallet_local_authenticator.dart';
import '../../../core/auth/wallet_verification_gate.dart';
import '../../../core/storage/wallet_mnemonic_repository.dart';
import '../../../core/ui/dex_toast.dart';
import '../../../l10n/dex_localizations.dart';
import '../../../widgets/dex_back_app_bar.dart';

class WalletSettingsPage extends StatelessWidget {
  WalletSettingsPage({
    WalletMnemonicRepository? walletRepository,
    WalletVerificationGate? verificationGate,
    Future<void> Function()? onDeleteWallet,
    super.key,
  }) : _walletRepository =
           walletRepository ?? KeychainWalletMnemonicRepository(),
       _verificationGate =
           verificationGate ??
           LocalAuthWalletVerificationGate(
             localAuthenticator: LocalAuthWalletAuthenticator(),
           ),
       _onDeleteWallet = onDeleteWallet;

  final WalletMnemonicRepository _walletRepository;
  final WalletVerificationGate _verificationGate;
  final Future<void> Function()? _onDeleteWallet;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DexBackAppBar(title: l10n.walletSettings),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(0, 12, 0, 24),
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(left: 18),
                    child: Text(
                      l10n.security,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8D8D98),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _SettingsActionCard(
                    title: l10n.exportRecoveryPhrase,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) {
                            return WalletExportMnemonicPage(
                              walletRepository: _walletRepository,
                              verificationGate: _verificationGate,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: _DeleteWalletButton(
                label: l10n.deleteWallet,
                onPressed: () => _showDeleteWalletSheet(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showDeleteWalletSheet(BuildContext context) async {
    final bool? deleted = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext sheetContext) {
        return _DeleteWalletConfirmSheet(
          verificationGate: _verificationGate,
          onDeleteWallet: _deleteWallet,
        );
      },
    );
    if (deleted == true && context.mounted) {
      Navigator.of(context).maybePop();
    }
  }

  Future<void> _deleteWallet() async {
    final Future<void> Function()? onDeleteWallet = _onDeleteWallet;
    if (onDeleteWallet != null) {
      await onDeleteWallet();
      return;
    }
    await _walletRepository.clearMnemonic();
  }
}

class _SettingsActionCard extends StatelessWidget {
  const _SettingsActionCard({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 22,
                    color: Color(0xFF8D8D98),
                  ),
                ],
              ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(left: 18),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFE6E8F0)),
        ),
      ],
    );
  }
}

class _DeleteWalletButton extends StatelessWidget {
  const _DeleteWalletButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          foregroundColor: const Color(0xFFE5484D),
          disabledForegroundColor: const Color(0xFFE5484D),
          side: const BorderSide(color: Color(0xFFFFD5D8)),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
          shape: const StadiumBorder(),
        ),
        child: isLoading
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFFE5484D),
                ),
              )
            : Text(label),
      ),
    );
  }
}

class _DeleteWalletConfirmSheet extends StatefulWidget {
  const _DeleteWalletConfirmSheet({
    required this.verificationGate,
    required this.onDeleteWallet,
  });

  final WalletVerificationGate verificationGate;
  final Future<void> Function() onDeleteWallet;

  @override
  State<_DeleteWalletConfirmSheet> createState() {
    return _DeleteWalletConfirmSheetState();
  }
}

class _DeleteWalletConfirmSheetState extends State<_DeleteWalletConfirmSheet> {
  bool _isDeleting = false;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const _BottomSheetDragHandle(),
            Text(
              l10n.deleteWalletConfirmTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                height: 1.3,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.deleteWalletConfirmDescription,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                height: 1.45,
                color: Color(0xFF70707B),
              ),
            ),
            if (_errorMessage != null) ...<Widget>[
              const SizedBox(height: 14),
              _DeleteWalletInlineError(message: _errorMessage!),
            ],
            const SizedBox(height: 22),
            _DeleteWalletButton(
              label: l10n.confirmDeleteWallet,
              onPressed: _confirmDelete,
              isLoading: _isDeleting,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    if (_isDeleting) {
      return;
    }
    setState(() {
      _isDeleting = true;
      _errorMessage = null;
    });

    try {
      final WalletLocalAuthResult authResult = await _verifyDeleteWallet();
      if (!mounted) {
        return;
      }
      if (!authResult.isAuthenticated) {
        setState(() {
          _isDeleting = false;
          _errorMessage = walletLocalAuthFailureMessage(
            context,
            authResult.failure,
          );
        });
        return;
      }

      await widget.onDeleteWallet();
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isDeleting = false;
        _errorMessage = context.dexL10n.deleteWalletFailedRetry;
      });
      DexToast.show(context, context.dexL10n.deleteWalletFailedRetry);
    }
  }

  @WalletVerificationRequired(
    WalletVerificationAction.deleteWallet,
    timing: WalletVerificationTiming.beforeSecretDelete,
  )
  Future<WalletLocalAuthResult> _verifyDeleteWallet() {
    return widget.verificationGate.verify(
      action: WalletVerificationAction.deleteWallet,
      localizedReason: context.dexL10n.verifyToDeleteWallet,
    );
  }
}

class _BottomSheetDragHandle extends StatelessWidget {
  const _BottomSheetDragHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 36,
        height: 4,
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: const Color(0xFFE0E0E0),
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

class _DeleteWalletInlineError extends StatelessWidget {
  const _DeleteWalletInlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFD5D8)),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 12,
          height: 1.35,
          color: Color(0xFFC62A2F),
        ),
      ),
    );
  }
}

class WalletExportMnemonicPage extends StatefulWidget {
  const WalletExportMnemonicPage({
    required this.walletRepository,
    WalletVerificationGate? verificationGate,
    super.key,
  }) : _verificationGate = verificationGate;

  final WalletMnemonicRepository walletRepository;
  final WalletVerificationGate? _verificationGate;

  @override
  State<WalletExportMnemonicPage> createState() =>
      _WalletExportMnemonicPageState();
}

class _WalletExportMnemonicPageState extends State<WalletExportMnemonicPage>
    with WidgetsBindingObserver {
  late final WalletVerificationGate _verificationGate;
  bool _isAuthenticating = false;
  bool _isRevealed = false;
  bool _isSuspended = false;
  String? _mnemonic;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _verificationGate =
        widget._verificationGate ??
        LocalAuthWalletVerificationGate(
          localAuthenticator: LocalAuthWalletAuthenticator(),
        );
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _hideMnemonic();
    unawaited(_verificationGate.stopVerification());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _isSuspended = false;
      case AppLifecycleState.inactive:
        if (_isAuthenticating && !_isRevealed) {
          return;
        }
        if (_isRevealed && mounted) {
          setState(_hideMnemonic);
        }
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        if (_isSuspended) {
          return;
        }
        _isSuspended = true;
        if (mounted) {
          setState(_hideMnemonic);
        }
        unawaited(_verificationGate.stopVerification());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DexBackAppBar(title: l10n.exportRecoveryPhrase),
      body: SafeArea(
        child: _ExportMnemonicView(
          mnemonic: _mnemonic,
          isRevealed: _isRevealed,
          isAuthenticating: _isAuthenticating,
          errorMessage: _errorMessage,
          onToggleReveal: _toggleReveal,
        ),
      ),
    );
  }

  Future<void> _toggleReveal() async {
    if (_isAuthenticating) {
      return;
    }
    if (_isRevealed) {
      setState(_hideMnemonic);
      return;
    }

    setState(() {
      _isAuthenticating = true;
      _errorMessage = null;
    });

    try {
      final WalletLocalAuthResult authResult = await _verificationGate.verify(
        action: WalletVerificationAction.revealMnemonic,
        localizedReason: context.dexL10n.authenticateToRevealMnemonic,
      );
      if (!mounted) {
        return;
      }
      if (!authResult.isAuthenticated) {
        setState(() {
          _isAuthenticating = false;
          _isRevealed = false;
          _mnemonic = null;
          _errorMessage = walletLocalAuthFailureMessage(
            context,
            authResult.failure,
          );
        });
        return;
      }

      final String? mnemonic = await widget.walletRepository.readMnemonic();
      if (!mounted) {
        return;
      }
      if (mnemonic == null || mnemonic.trim().isEmpty) {
        setState(() {
          _isAuthenticating = false;
          _isRevealed = false;
          _mnemonic = null;
          _errorMessage = context.dexL10n.mnemonicUnavailable;
        });
        return;
      }
      setState(() {
        _mnemonic = mnemonic.trim();
        _isRevealed = true;
        _isAuthenticating = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isAuthenticating = false;
        _isRevealed = false;
        _mnemonic = null;
        _errorMessage = context.dexL10n.failedLoadMnemonicRetry;
      });
    }
  }

  void _hideMnemonic() {
    _isRevealed = false;
    _mnemonic = null;
    _isAuthenticating = false;
  }
}

class _ExportMnemonicView extends StatelessWidget {
  const _ExportMnemonicView({
    required this.mnemonic,
    required this.isRevealed,
    required this.isAuthenticating,
    required this.errorMessage,
    required this.onToggleReveal,
  });

  final String? mnemonic;
  final bool isRevealed;
  final bool isAuthenticating;
  final String? errorMessage;
  final VoidCallback onToggleReveal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    final List<String> words = isRevealed
        ? (mnemonic ?? '')
              .trim()
              .split(RegExp(r'\s+'))
              .where((String item) => item.isNotEmpty)
              .toList(growable: false)
        : List<String>.filled(12, '');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7E8),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFF5DEB8)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const Icon(
                Icons.warning_amber_rounded,
                size: 18,
                color: Color(0xFFB7791F),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.neverShareRecoveryPhrase,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: Color(0xFF8A5A12),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorMessage != null) ...<Widget>[
          const SizedBox(height: 14),
          _ExportInlineError(message: errorMessage!),
        ],
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7FA),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE9E9EF)),
          ),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: words.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 46,
            ),
            itemBuilder: (BuildContext context, int index) {
              return _ExportMnemonicWordTile(
                index: index + 1,
                word: words[index],
                isRevealed: isRevealed,
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: isAuthenticating ? null : onToggleReveal,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
            side: const BorderSide(color: Color(0xFFD9D9E2)),
            foregroundColor: const Color(0xFF111111),
            shape: const StadiumBorder(),
          ),
          icon: isAuthenticating
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(
                  isRevealed ? Icons.visibility_off_outlined : Icons.visibility,
                  size: 18,
                ),
          label: Text(isRevealed ? l10n.hide : l10n.reveal),
        ),
      ],
    );
  }
}

class _ExportMnemonicWordTile extends StatelessWidget {
  const _ExportMnemonicWordTile({
    required this.index,
    required this.word,
    required this.isRevealed,
  });

  final int index;
  final String word;
  final bool isRevealed;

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
              isRevealed ? word : '••••',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExportInlineError extends StatelessWidget {
  const _ExportInlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFD5DA)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.error_outline_rounded,
            size: 18,
            color: Color(0xFFBE123C),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 12,
                height: 1.35,
                color: Color(0xFF9F1239),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
