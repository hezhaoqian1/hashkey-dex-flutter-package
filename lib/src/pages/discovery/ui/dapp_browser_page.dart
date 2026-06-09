import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kDebugMode, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;
import 'package:wallet/wallet.dart';
import 'package:web3dart/json_rpc.dart' as web3_rpc;
import 'package:web3dart/web3dart.dart';

import '../../../core/amount/amount_units.dart';
import '../../../core/auth/wallet_local_auth_messages.dart';
import '../../../core/auth/wallet_local_authenticator.dart';
import '../../../core/auth/wallet_verification_gate.dart';
import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/logging/dex_logger.dart';
import '../../../core/result.dart';
import '../../../core/storage/wallet_mnemonic_repository.dart';
import '../../../l10n/dex_service_error_localizations.dart';
import '../../../l10n/dex_localizations.dart';
import '../data/dapp_transaction_risk_guard.dart';

const String _evmBridgeHandlerName = 'dex_evm_bridge';
const String _evmProviderScriptGroupName = 'dex_evm_provider';
const String _erc20ApproveSelector = '095ea7b3';
const String _erc20TransferSelector = 'a9059cbb';
const String _erc20TransferFromSelector = '23b872dd';
const String _hskUsdtContractAddress =
    '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029';
const String _hskUsdcContractAddress =
    '0x054ed45810dbbab8b27668922d110669c9d88d0a';
const String _hskTestnetUsdcContractAddress =
    '0x93f960a8dab5a541e93e6ddacd54f49a1750de81';
const String _permit2ContractAddress =
    '0x000000000022d473030f116ddee9f6b43ac78ba3';
const Set<String> _knownHskSwapHosts = <String>{
  'app.hskswap.com',
  'hskswap-qa.hashkeychain.net',
};
const Set<String> _forwardableEvmReadOnlyRpcMethods = <String>{
  'eth_blockNumber',
  'eth_call',
  'eth_createAccessList',
  'eth_estimateGas',
  'eth_feeHistory',
  'eth_gasPrice',
  'eth_getBalance',
  'eth_getBlockByHash',
  'eth_getBlockByNumber',
  'eth_getBlockReceipts',
  'eth_getBlockTransactionCountByHash',
  'eth_getBlockTransactionCountByNumber',
  'eth_getCode',
  'eth_getLogs',
  'eth_getProof',
  'eth_getStorageAt',
  'eth_getTransactionByBlockHashAndIndex',
  'eth_getTransactionByBlockNumberAndIndex',
  'eth_getTransactionByHash',
  'eth_getTransactionCount',
  'eth_getTransactionReceipt',
  'eth_maxPriorityFeePerGas',
  'eth_syncing',
  'net_listening',
  'net_peerCount',
  'web3_clientVersion',
  'web3_sha3',
};

@visibleForTesting
String debugDappOriginKey(Uri uri) => _dappOriginKey(uri);

@visibleForTesting
bool debugIsAllowedDappMainFrameUri(Uri uri) {
  return _isAllowedDappMainFrameUri(uri);
}

@visibleForTesting
bool debugIsAllowedDappWalletOrigin(Uri uri) {
  return _isAllowedDappWalletOrigin(uri);
}

@visibleForTesting
String debugShortAddress(String address) => _formatShortAddress(address);

@visibleForTesting
bool debugIsForwardableEvmRpcMethod(String method) {
  return _forwardableEvmReadOnlyRpcMethods.contains(method);
}

@visibleForTesting
List<String> debugExtractDappTransactionRiskAddresses({
  required String accountAddress,
  String? toAddress,
  Uint8List? data,
}) {
  final EthereumAddress? to = toAddress == null || toAddress.trim().isEmpty
      ? null
      : EthereumAddress.fromHex(toAddress);
  return _extractDappTransactionRiskAddresses(
    accountAddress: accountAddress,
    toAddress: to,
    data: data,
  );
}

String _dappOriginKey(Uri uri) {
  final String scheme = uri.scheme.toLowerCase();
  final String host = uri.host.toLowerCase();
  if (scheme.isEmpty || host.isEmpty) {
    return '';
  }

  final String formattedHost = host.contains(':') ? '[$host]' : host;
  final bool hasDefaultPort =
      (scheme == 'https' && (!uri.hasPort || uri.port == 443)) ||
      (scheme == 'http' && (!uri.hasPort || uri.port == 80));
  final String port = hasDefaultPort ? '' : ':${uri.port}';
  return '$scheme://$formattedHost$port';
}

bool _isAllowedDappMainFrameUri(Uri uri) {
  final String scheme = uri.scheme.toLowerCase();
  if (scheme.isEmpty) {
    return true;
  }
  if (scheme == 'https') {
    return _dappOriginKey(uri).isNotEmpty;
  }
  if (scheme == 'http') {
    return kDebugMode && _isLoopbackHost(uri.host);
  }
  return uri.toString() == 'about:blank';
}

bool _isAllowedDappSubFrameUri(Uri uri) {
  final String scheme = uri.scheme.toLowerCase();
  if (scheme.isEmpty) {
    return true;
  }
  return const <String>{
    'https',
    'http',
    'about',
    'data',
    'blob',
  }.contains(scheme);
}

bool _isAllowedDappWalletOrigin(Uri uri) {
  final String scheme = uri.scheme.toLowerCase();
  if (scheme == 'https') {
    return _dappOriginKey(uri).isNotEmpty;
  }
  return kDebugMode && scheme == 'http' && _isLoopbackHost(uri.host);
}

bool _isLoopbackHost(String host) {
  final String normalized = host.toLowerCase();
  return normalized == 'localhost' ||
      normalized == '127.0.0.1' ||
      normalized == '::1' ||
      normalized == '[::1]';
}

String _formatShortAddress(String address) {
  final String value = address.trim();
  if (value.length <= 14) {
    return value;
  }
  return '${value.substring(0, 6)}...${value.substring(value.length - 4)}';
}

List<String> _extractDappTransactionRiskAddresses({
  required String accountAddress,
  required EthereumAddress? toAddress,
  required Uint8List? data,
}) {
  final List<String> addresses = <String>[];
  _addDappTransactionRiskAddress(addresses, accountAddress);
  if (toAddress != null) {
    _addDappTransactionRiskAddress(addresses, toAddress.eip55With0x);
  }
  for (final EthereumAddress address in _decodeEvmCallRiskAddresses(data)) {
    _addDappTransactionRiskAddress(addresses, address.eip55With0x);
  }
  return List<String>.unmodifiable(addresses);
}

void _addDappTransactionRiskAddress(List<String> addresses, String address) {
  final String normalized = address.trim();
  if (!EvmAccount.isValidAddress(normalized)) {
    return;
  }
  final String checksum = EthereumAddress.fromHex(normalized).eip55With0x;
  final String key = checksum.toLowerCase();
  if (addresses.any((String item) => item.toLowerCase() == key)) {
    return;
  }
  addresses.add(checksum);
}

List<EthereumAddress> _decodeEvmCallRiskAddresses(Uint8List? data) {
  if (data == null || data.length < 4) {
    return const <EthereumAddress>[];
  }
  final String selector = _bytesToHex(data.sublist(0, 4));
  if (selector == _erc20ApproveSelector || selector == _erc20TransferSelector) {
    final EthereumAddress? address = _decodeEvmAbiAddressWord(data, 0);
    return address == null
        ? const <EthereumAddress>[]
        : <EthereumAddress>[address];
  }
  if (selector == _erc20TransferFromSelector) {
    return <EthereumAddress>[
      if (_decodeEvmAbiAddressWord(data, 0) case final EthereumAddress from)
        from,
      if (_decodeEvmAbiAddressWord(data, 1) case final EthereumAddress to) to,
    ];
  }
  return const <EthereumAddress>[];
}

EthereumAddress? _decodeEvmAbiAddressWord(Uint8List data, int wordIndex) {
  final int offset = 4 + wordIndex * 32;
  if (data.length < offset + 32) {
    return null;
  }
  final String addressHex = _bytesToHex(data.sublist(offset + 12, offset + 32));
  return EthereumAddress.fromHex('0x$addressHex');
}

String _bytesToHex(Uint8List bytes) {
  final StringBuffer buffer = StringBuffer();
  for (final int byte in bytes) {
    buffer.write(byte.toRadixString(16).padLeft(2, '0'));
  }
  return buffer.toString();
}

String _kytChainForEvmChain(EvmChainConfig chain) {
  return switch (chain.key) {
    EvmChainRegistry.hskMainnetKey ||
    EvmChainRegistry.hskTestnetKey => 'hashkey',
    EvmChainRegistry.ethereumMainnetKey => 'ethereum',
    EvmChainRegistry.bscMainnetKey => 'bsc',
    _ => 'evm',
  };
}

const String _hashKeyWalletProviderIconAssetPath =
    'packages/dex/assets/images/dapp_wallet_icon.png';

Future<String> _loadHashKeyWalletProviderIconDataUrl() async {
  final ByteData data = await rootBundle.load(
    _hashKeyWalletProviderIconAssetPath,
  );
  return 'data:image/png;base64,${base64Encode(data.buffer.asUint8List())}';
}

/// In-app browser for opening DApps from the search page.
class DexDappBrowserPage extends StatefulWidget {
  const DexDappBrowserPage({
    required this.initialUri,
    this.walletAddress,
    this.verificationGate,
    this.transactionRiskGuard,
    super.key,
  });

  final Uri initialUri;
  final String? walletAddress;
  final WalletVerificationGate? verificationGate;
  final DexDappTransactionRiskGuard? transactionRiskGuard;

  @override
  State<DexDappBrowserPage> createState() => _DexDappBrowserPageState();
}

class _DexDappBrowserPageState extends State<DexDappBrowserPage> {
  static final _logger = DexLogger.logger('dapp_browser');
  final WalletMnemonicRepository _walletRepository =
      KeychainWalletMnemonicRepository();
  final Set<String> _trustedEvmOrigins = <String>{};
  final Map<String, EvmAccount> _cachedEvmAccounts = <String, EvmAccount>{};
  final Map<String, String> _evmCallBatchTransactionHashes = <String, String>{};
  final http.Client _evmRpcHttpClient = http.Client();
  late final Future<String> _providerIconDataUrl;
  late final WalletVerificationGate _verificationGate;
  late final DexDappTransactionRiskGuard _transactionRiskGuard;

  InAppWebViewController? _controller;
  late Uri _currentUri;

  String _selectedEvmChainKey = EvmChainRegistry.defaultChainKey;
  bool _isEvmConnected = false;
  String? _connectedEvmOrigin;
  bool _hasError = false;
  double _progress = 0;
  int _evmRpcRequestId = 1;

  @override
  void initState() {
    super.initState();
    _currentUri = widget.initialUri;
    _providerIconDataUrl = _loadHashKeyWalletProviderIconDataUrl();
    _verificationGate =
        widget.verificationGate ??
        LocalAuthWalletVerificationGate(
          localAuthenticator: LocalAuthWalletAuthenticator(),
        );
    _transactionRiskGuard =
        widget.transactionRiskGuard ?? ApiDexDappTransactionRiskGuard();
  }

  @override
  void dispose() {
    unawaited(_verificationGate.stopVerification());
    _evmRpcHttpClient.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String origin = _displayOrigin;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: <Widget>[
                  _TopIconButton(
                    icon: Icons.close,
                    onPressed: _onLeadingPressed,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: _TopChip(text: origin, isMuted: true)),
                ],
              ),
            ),
            if (!_hasError && _progress < 1)
              LinearProgressIndicator(
                value: _progress,
                minHeight: 2,
                backgroundColor: Colors.grey.shade200,
              ),
            Expanded(
              child: _hasError
                  ? _BrowserErrorView(onRetry: _reload)
                  : FutureBuilder<String>(
                      future: _providerIconDataUrl,
                      builder:
                          (
                            BuildContext context,
                            AsyncSnapshot<String> snapshot,
                          ) {
                            if (!snapshot.hasData) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            return InAppWebView(
                              initialUrlRequest: URLRequest(
                                url: WebUri.uri(widget.initialUri),
                              ),
                              initialSettings: InAppWebViewSettings(
                                javaScriptEnabled: true,
                                javaScriptCanOpenWindowsAutomatically: true,
                                transparentBackground: false,
                                useShouldOverrideUrlLoading: true,
                              ),
                              initialUserScripts:
                                  UnmodifiableListView<UserScript>(<UserScript>[
                                    _buildEvmProviderUserScript(
                                      providerIconDataUrl: snapshot.data!,
                                    ),
                                  ]),
                              onWebViewCreated: _onWebViewCreated,
                              shouldOverrideUrlLoading:
                                  _handleShouldOverrideUrlLoading,
                              onLoadStart: _onLoadStart,
                              onLoadStop: _onLoadStop,
                              onProgressChanged: _onProgressChanged,
                              onUpdateVisitedHistory: _onUpdateVisitedHistory,
                              onReceivedError: _onReceivedError,
                              onConsoleMessage: _onConsoleMessage,
                            );
                          },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String get _displayOrigin {
    final String origin = _currentDappOrigin;
    return origin.isEmpty ? _currentUri.toString() : origin;
  }

  String get _currentDappOrigin {
    return _dappOriginKey(_currentUri);
  }

  void _applyCurrentUri(Uri uri) {
    final bool originChanged = _currentDappOrigin != _dappOriginKey(uri);
    _currentUri = uri;
    if (originChanged) {
      _clearEvmConnection();
    }
  }

  void _clearEvmConnection() {
    _isEvmConnected = false;
    _connectedEvmOrigin = null;
  }

  void _ensureTrustedBridgeCaller({
    required String callerOrigin,
    required bool isMainFrame,
  }) {
    final String currentOrigin = _currentDappOrigin;
    if (isMainFrame &&
        currentOrigin.isNotEmpty &&
        callerOrigin == currentOrigin &&
        _isAllowedDappWalletOrigin(_currentUri)) {
      return;
    }
    throw _BridgeException(context.dexL10n.walletNotConnected, code: 4100);
  }

  void _onWebViewCreated(InAppWebViewController controller) {
    _controller = controller;
    controller.addJavaScriptHandler(
      handlerName: _evmBridgeHandlerName,
      callback: _handleEvmBridgeRequestFromJavaScript,
    );
  }

  void _onConsoleMessage(
    InAppWebViewController controller,
    ConsoleMessage message,
  ) {
    if (!kDebugMode) {
      return;
    }
    _logger.fine('WebView console ${message.messageLevel}: ${message.message}');
  }

  Future<NavigationActionPolicy> _handleShouldOverrideUrlLoading(
    InAppWebViewController controller,
    NavigationAction navigationAction,
  ) async {
    final WebUri? uri = navigationAction.request.url;
    if (uri == null) {
      return NavigationActionPolicy.ALLOW;
    }

    final Uri dartUri = uri.uriValue;
    if (navigationAction.isForMainFrame) {
      if (_isAllowedDappMainFrameUri(dartUri)) {
        return NavigationActionPolicy.ALLOW;
      }
      _logger.warning(
        'Blocked unsafe DApp main-frame navigation.',
        <String, Object?>{'uri': dartUri.toString()},
      );
      return NavigationActionPolicy.CANCEL;
    }

    if (_isAllowedDappSubFrameUri(dartUri)) {
      return NavigationActionPolicy.ALLOW;
    }

    return NavigationActionPolicy.CANCEL;
  }

  void _onLoadStart(InAppWebViewController controller, WebUri? uri) {
    if (!mounted) {
      return;
    }

    final Uri nextUri = uri?.uriValue ?? _currentUri;

    setState(() {
      if (uri != null) {
        _applyCurrentUri(nextUri);
      }
      _hasError = false;
      _progress = 0;
    });
  }

  Future<void> _onLoadStop(
    InAppWebViewController controller,
    WebUri? uri,
  ) async {
    if (!mounted) {
      return;
    }

    setState(() {
      if (uri != null) {
        _applyCurrentUri(uri.uriValue);
      }
      _progress = 1;
    });

    await _syncEvmProviderState();
  }

  void _onProgressChanged(InAppWebViewController controller, int progress) {
    if (!mounted) {
      return;
    }

    setState(() {
      _progress = progress.clamp(0, 100) / 100;
    });
  }

  void _onUpdateVisitedHistory(
    InAppWebViewController controller,
    WebUri? uri,
    bool? isReload,
  ) {
    if (!mounted || uri == null) {
      return;
    }

    setState(() {
      _applyCurrentUri(uri.uriValue);
    });
  }

  void _onReceivedError(
    InAppWebViewController controller,
    WebResourceRequest request,
    WebResourceError error,
  ) {
    if (!mounted) {
      return;
    }

    if (request.isForMainFrame != true) {
      return;
    }

    if (error.type == WebResourceErrorType.CANCELLED) {
      return;
    }

    _logger.warning('WebView main-frame load failed.', <String, Object?>{
      'uri': request.url.uriValue.toString(),
      'isForMainFrame': request.isForMainFrame,
      'type': error.type.toString(),
      'description': error.description,
    });

    setState(() {
      _hasError = true;
    });
  }

  Future<Map<String, dynamic>> _handleEvmBridgeRequestFromJavaScript(
    JavaScriptHandlerFunctionData data,
  ) {
    return _handleEvmBridgeRequest(
      data.args,
      callerOrigin: _dappOriginKey(data.origin.uriValue),
      isMainFrame: data.isMainFrame,
    );
  }

  Future<Map<String, dynamic>> _handleEvmBridgeRequest(
    List<dynamic> args, {
    required String callerOrigin,
    required bool isMainFrame,
  }) async {
    final l10n = context.dexL10n;
    try {
      _ensureTrustedBridgeCaller(
        callerOrigin: callerOrigin,
        isMainFrame: isMainFrame,
      );
      final Map<String, dynamic> payload = _decodePayload(args);
      final String method = payload['method'] as String? ?? '';
      final Object? rawParams = payload['params'];
      _logger.fine('EVM bridge request $method ${jsonEncode(rawParams)}');

      final Object? result = switch (method) {
        'eth_requestAccounts' => await _handleEvmRequestAccounts(prompt: true),
        'eth_accounts' => await _handleEvmRequestAccounts(prompt: false),
        'eth_chainId' => _currentEvmChainIdHex,
        'net_version' => _currentEvmChain.chainId.toString(),
        'eth_coinbase' =>
          _isEvmConnected
              ? (await _requireEvmAccount(chain: _currentEvmChain)).address
              : null,
        'personal_sign' => await _handleEvmPersonalSign(rawParams),
        'eth_sendTransaction' ||
        'wallet_sendTransaction' => await _handleEvmSendTransaction(rawParams),
        'wallet_sendCalls' => await _handleEvmSendCalls(rawParams),
        'wallet_getCallsStatus' => await _handleEvmGetCallsStatus(rawParams),
        'wallet_showCallsStatus' => _handleEvmShowCallsStatus(rawParams),
        'wallet_getCapabilities' => _handleEvmGetCapabilities(rawParams),
        'wallet_switchEthereumChain' => await _handleEvmSwitchChain(rawParams),
        'wallet_addEthereumChain' => await _handleEvmAddChain(rawParams),
        'wallet_requestPermissions' => await _handleEvmRequestPermissions(
          rawParams,
        ),
        'wallet_getPermissions' => _handleEvmGetPermissions(),
        'eth_sign' ||
        'eth_signTypedData' ||
        'eth_signTypedData_v3' ||
        'eth_signTypedData_v4' ||
        'eth_signTransaction' ||
        'eth_decrypt' ||
        'wallet_watchAsset' ||
        'wallet_revokePermissions' => throw _BridgeException(
          l10n.unsupportedWalletMethod,
          code: 4200,
        ),
        _ => await _handleUnknownEvmMethod(method, rawParams),
      };

      _logger.fine('EVM bridge response $method ${jsonEncode(result)}');
      return <String, dynamic>{'ok': true, 'result': result};
    } on _BridgeException catch (error) {
      _logger.warning('EVM bridge rejected ${error.code}: ${error.message}');
      return <String, dynamic>{
        'ok': false,
        'error': error.message,
        'code': error.code,
        if (error.data != null) 'data': error.data,
      };
    } catch (error, stackTrace) {
      _logger.warning('EVM bridge request failed.', error, stackTrace);
      final Object? data = _bridgeErrorData(error);
      return <String, dynamic>{
        'ok': false,
        'error': _bridgeErrorMessage(error, fallback: l10n.walletRequestFailed),
        'code': _bridgeErrorCode(error) ?? -32000,
        'data': ?data,
      };
    }
  }

  Future<Object?> _handleUnknownEvmMethod(
    String method,
    Object? rawParams,
  ) async {
    final l10n = context.dexL10n;
    if (_isForwardableEvmRpcMethod(method)) {
      return _forwardEvmRpc(method, _asList(rawParams));
    }
    throw _BridgeException(l10n.unsupportedWalletMethod, code: 4200);
  }

  Map<String, dynamic> _decodePayload(List<dynamic> args) {
    if (args.isEmpty) {
      return const <String, dynamic>{};
    }

    final dynamic input = args.first;
    if (input is String) {
      try {
        final dynamic decoded = jsonDecode(input);
        return _asMap(decoded);
      } catch (_) {
        return const <String, dynamic>{};
      }
    }

    return _asMap(input);
  }

  Map<String, dynamic> _asMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return <String, dynamic>{};
  }

  List<dynamic> _asList(Object? value) {
    if (value is List<dynamic>) {
      return value;
    }
    if (value is List) {
      return List<dynamic>.from(value);
    }
    return <dynamic>[];
  }

  EvmChainConfig get _currentEvmChain {
    return EvmChainRegistry.resolve(_selectedEvmChainKey);
  }

  String get _currentEvmChainIdHex {
    return _formatHexQuantity(BigInt.from(_currentEvmChain.chainId));
  }

  UserScript _buildEvmProviderUserScript({
    required String providerIconDataUrl,
  }) {
    return UserScript(
      groupName: _evmProviderScriptGroupName,
      source: buildDexEvmProviderInjectionScript(
        _currentEvmChain,
        providerIconDataUrl: providerIconDataUrl,
      ),
      injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
      forMainFrameOnly: true,
    );
  }

  Future<void> _updateEvmProviderUserScript() async {
    final InAppWebViewController? controller = _controller;
    if (controller == null) {
      return;
    }

    try {
      await controller.removeUserScriptsByGroupName(
        groupName: _evmProviderScriptGroupName,
      );
      await controller.addUserScript(
        userScript: _buildEvmProviderUserScript(
          providerIconDataUrl: await _providerIconDataUrl,
        ),
      );
    } catch (_) {
      // Keep the current page usable even if script refresh is unavailable.
    }
  }

  Future<void> _syncEvmProviderState() async {
    final InAppWebViewController? controller = _controller;
    if (controller == null) {
      return;
    }

    final List<String> accounts = await _currentEvmProviderAccounts();

    try {
      await controller.evaluateJavascript(
        source: _buildEvmProviderStateSyncScript(
          chainIdHex: _currentEvmChainIdHex,
          accounts: accounts,
        ),
      );
    } catch (_) {
      // Ignore transient page script errors.
    }
  }

  Future<List<String>> _currentEvmProviderAccounts() async {
    final String origin = _currentDappOrigin;
    if (!_isEvmConnected ||
        _connectedEvmOrigin != origin ||
        !_trustedEvmOrigins.contains(origin)) {
      return const <String>[];
    }

    final EvmAccount? account = await _resolveEvmAccount(
      chain: _currentEvmChain,
    );
    if (account == null) {
      return const <String>[];
    }
    return <String>[account.address];
  }

  Future<List<String>> _handleEvmRequestAccounts({required bool prompt}) async {
    final l10n = context.dexL10n;
    final String origin = _currentDappOrigin;
    if (!_isAllowedDappWalletOrigin(_currentUri) || origin.isEmpty) {
      if (prompt) {
        throw _BridgeException(l10n.walletNotConnected, code: 4100);
      }
      return <String>[];
    }

    final bool isTrusted = _trustedEvmOrigins.contains(origin);

    if (prompt && !isTrusted) {
      final EvmAccount account = await _requireEvmAccount(
        chain: _currentEvmChain,
      );
      final bool approved = await _confirmWalletRequest(
        _WalletRequestDialogData(
          title: l10n.connectWallet,
          summary: l10n.connectWalletSummary,
          fields: _buildBaseRequestFields(
            address: account.address,
            network: _currentEvmChain.displayName,
          ),
          warning: l10n.approveTrustedDappWarning,
        ),
      );
      if (!approved) {
        throw _BridgeException(l10n.userRejectedRequest, code: 4001);
      }
      _trustedEvmOrigins.add(origin);
    }

    if (!_trustedEvmOrigins.contains(origin)) {
      return <String>[];
    }

    final EvmAccount account = await _requireEvmAccount(
      chain: _currentEvmChain,
    );
    _isEvmConnected = true;
    _connectedEvmOrigin = origin;
    return <String>[account.address];
  }

  Future<String> _handleEvmPersonalSign(Object? rawParams) async {
    final l10n = context.dexL10n;
    _ensureEvmConnected();

    final EvmAccount account = await _requireEvmAccount(
      chain: _currentEvmChain,
    );
    final Uint8List messageBytes = _extractEvmMessageBytes(
      _asList(rawParams),
      account.address,
    );
    if (messageBytes.isEmpty) {
      throw _BridgeException(l10n.invalidMessagePayload);
    }

    final bool approved = await _confirmWalletRequest(
      _WalletRequestDialogData(
        title: l10n.signMessage,
        summary: l10n.signMessageSummary,
        fields: <_WalletRequestField>[
          ..._buildBaseRequestFields(
            address: account.address,
            network: _currentEvmChain.displayName,
          ),
          _WalletRequestField(
            label: l10n.messageLabel,
            value: _buildMessageValue(messageBytes),
          ),
        ],
        warning: l10n.approveTrustedDappWarning,
      ),
    );
    if (!approved) {
      throw _BridgeException(l10n.userRejectedRequest, code: 4001);
    }

    await _verifyDappSignMessage();

    return account.signPersonalMessageBytes(messageBytes);
  }

  Future<String> _handleEvmSendTransaction(Object? rawParams) async {
    final l10n = context.dexL10n;
    _ensureEvmConnected();

    final List<dynamic> params = _asList(rawParams);
    final Map<String, dynamic> tx = _asMap(
      params.isNotEmpty ? params.first : null,
    );
    if (tx.isEmpty) {
      throw _BridgeException(l10n.invalidTransactionPayload);
    }

    final EvmChainConfig chain = _currentEvmChain;
    final EvmAccount account = await _requireEvmAccount(chain: chain);
    final String requestedFrom = _readString(tx['from']);
    if (requestedFrom.isNotEmpty &&
        requestedFrom.toLowerCase() != account.address.toLowerCase()) {
      throw _BridgeException(l10n.currentWalletNotRequired, code: 4100);
    }

    final BigInt? requestedChainId = _parseOptionalEvmChainId(tx, 'chainId');
    if (requestedChainId != null &&
        requestedChainId != BigInt.from(chain.chainId)) {
      throw _BridgeException(l10n.requestedNetworkNotSupported, code: 4902);
    }

    final String toValue = _readString(tx['to']);
    EthereumAddress? toAddress;
    if (toValue.isNotEmpty) {
      if (!EvmAccount.isValidAddress(toValue)) {
        throw _BridgeException(l10n.invalidTransactionPayload);
      }
      toAddress = EthereumAddress.fromHex(toValue);
    }

    final BigInt? valueWei = _parseOptionalHexQuantity(tx, 'value');
    final Uint8List? data = _parseOptionalHexBytesByKeys(tx, const <String>[
      'data',
      'input',
    ]);
    final int? gasLimit = _parseOptionalHexQuantityByKeys(tx, const <String>[
      'gas',
      'gasLimit',
    ])?.toInt();
    final int? nonce = _parseOptionalHexQuantity(tx, 'nonce')?.toInt();
    final EtherAmount? gasPrice = _parseOptionalWeiAmount(tx, 'gasPrice');
    final EtherAmount? maxFeePerGas = _parseOptionalWeiAmount(
      tx,
      'maxFeePerGas',
    );
    final EtherAmount? maxPriorityFeePerGas = _parseOptionalWeiAmount(
      tx,
      'maxPriorityFeePerGas',
    );

    final _EvmTransactionPreview preview = _buildEvmTransactionPreview(
      account: account,
      chain: chain,
      toAddress: toAddress,
      valueWei: valueWei,
      data: data,
    );
    await _verifyDappTransactionRisk(
      chain: chain,
      addresses: _extractDappTransactionRiskAddresses(
        accountAddress: account.address,
        toAddress: toAddress,
        data: data,
      ),
    );

    final bool approved = await _confirmWalletRequest(preview.toDialogData());
    if (!approved) {
      throw _BridgeException(l10n.userRejectedRequest, code: 4001);
    }

    await _verifyDappSendTransaction();

    final http.Client httpClient = http.Client();
    final Web3Client client = Web3Client(chain.rpcUrl, httpClient);
    try {
      _logger.fine(
        'EVM send transaction ${jsonEncode(<String, Object?>{'chainId': chain.chainId, 'from': account.address, 'to': toAddress?.eip55With0x, 'value': valueWei?.toString(), 'dataBytes': data?.length, 'gas': gasLimit, 'nonce': nonce, 'hasGasPrice': gasPrice != null, 'hasMaxFeePerGas': maxFeePerGas != null, 'hasMaxPriorityFeePerGas': maxPriorityFeePerGas != null})}',
      );
      final Transaction transaction = Transaction(
        from: account.ethereumAddress,
        to: toAddress,
        value: valueWei == null ? null : EtherAmount.inWei(valueWei),
        data: data,
        nonce: nonce,
        maxGas: gasLimit,
        gasPrice: maxFeePerGas == null && maxPriorityFeePerGas == null
            ? gasPrice
            : null,
        maxFeePerGas: maxFeePerGas,
        maxPriorityFeePerGas: maxPriorityFeePerGas,
      );
      return await client.sendTransaction(
        EthPrivateKey.fromHex(account.privateKeyHex),
        transaction,
        chainId: chain.chainId,
      );
    } finally {
      await client.dispose();
      httpClient.close();
    }
  }

  Future<Map<String, dynamic>> _handleEvmSendCalls(Object? rawParams) async {
    final l10n = context.dexL10n;
    _ensureEvmConnected();

    final List<dynamic> params = _asList(rawParams);
    final Map<String, dynamic> request = _asMap(
      params.isNotEmpty ? params.first : null,
    );
    final List<dynamic> calls = _asList(request['calls']);
    if (calls.isEmpty) {
      throw _BridgeException(l10n.invalidTransactionPayload);
    }
    _rejectUnsupportedEvmCapabilities(request['capabilities']);
    for (final Object? call in calls) {
      _rejectUnsupportedEvmCapabilities(_asMap(call)['capabilities']);
    }

    final String requestedId = _readString(request['id']);
    if (requestedId.isNotEmpty &&
        _evmCallBatchTransactionHashes.containsKey(requestedId)) {
      throw const _BridgeException('Duplicate call bundle id.', code: 5720);
    }

    final BigInt? requestedChainId = _parseEvmChainId(request['chainId']);
    if (requestedChainId == null) {
      throw _BridgeException(l10n.invalidTransactionPayload, code: -32602);
    }
    if (requestedChainId != BigInt.from(_currentEvmChain.chainId)) {
      throw _BridgeException(l10n.requestedNetworkNotSupported, code: 5710);
    }

    if (calls.length != 1) {
      final bool atomicRequired = request['atomicRequired'] == true;
      throw _BridgeException(
        atomicRequired
            ? 'Atomic batch transactions are not supported.'
            : 'Multiple call batches are not supported.',
        code: atomicRequired ? 5760 : 5740,
      );
    }

    final Map<String, dynamic> tx = _asMap(calls.first);
    if (tx.isEmpty) {
      throw _BridgeException(l10n.invalidTransactionPayload);
    }

    final String requestedFrom = _readString(request['from']);
    if (requestedFrom.isNotEmpty && !_hasPresentValue(tx, 'from')) {
      tx['from'] = requestedFrom;
    }
    if (_hasPresentValue(request, 'chainId') &&
        !_hasPresentValue(tx, 'chainId')) {
      tx['chainId'] = request['chainId'];
    }

    final String hash = await _handleEvmSendTransaction(<Map<String, dynamic>>[
      tx,
    ]);
    final String id = requestedId.isEmpty ? hash : requestedId;
    _evmCallBatchTransactionHashes[id] = hash;
    return <String, dynamic>{'id': id};
  }

  Future<Map<String, dynamic>> _handleEvmGetCallsStatus(
    Object? rawParams,
  ) async {
    final l10n = context.dexL10n;
    final String id = _readEvmCallBatchId(rawParams);
    if (id.isEmpty) {
      throw _BridgeException(l10n.invalidTransactionPayload, code: -32602);
    }
    final String? transactionHash = _evmCallBatchTransactionHashes[id];
    if (transactionHash == null) {
      throw const _BridgeException('Unknown call bundle id.', code: 5730);
    }

    final Object? result = await _forwardEvmRpc(
      'eth_getTransactionReceipt',
      <String>[transactionHash],
    );
    final Map<String, dynamic> receipt = _asMap(result);
    if (receipt.isEmpty) {
      return <String, dynamic>{
        'version': '2.0.0',
        'id': id,
        'chainId': _currentEvmChainIdHex,
        'atomic': false,
        'status': 100,
        'receipts': <Map<String, dynamic>>[],
      };
    }

    final BigInt? status = _parseHexQuantity(receipt['status']);
    return <String, dynamic>{
      'version': '2.0.0',
      'id': id,
      'chainId': _currentEvmChainIdHex,
      'atomic': false,
      'status': status == BigInt.one ? 200 : 500,
      'receipts': <Map<String, dynamic>>[receipt],
    };
  }

  Object? _handleEvmShowCallsStatus(Object? rawParams) {
    final l10n = context.dexL10n;
    final String id = _readEvmCallBatchId(rawParams);
    if (id.isEmpty) {
      throw _BridgeException(l10n.invalidTransactionPayload, code: -32602);
    }
    if (!_evmCallBatchTransactionHashes.containsKey(id)) {
      throw const _BridgeException('Unknown call bundle id.', code: 5730);
    }
    return null;
  }

  Map<String, dynamic> _handleEvmGetCapabilities(Object? rawParams) {
    final List<dynamic> params = _asList(rawParams);
    final List<dynamic> requestedChains = params.length > 1
        ? _asList(params[1])
        : const <dynamic>[];
    final Iterable<EvmChainConfig> chains = requestedChains.isEmpty
        ? <EvmChainConfig>[_currentEvmChain]
        : requestedChains.map(_parseEvmChainId).whereType<BigInt>().map((
            BigInt chainId,
          ) {
            return EvmChainRegistry.resolveByChainId(chainId.toInt());
          }).whereType<EvmChainConfig>();

    return <String, dynamic>{
      for (final EvmChainConfig chain in chains)
        _formatHexQuantity(BigInt.from(chain.chainId)): <String, dynamic>{
          'atomic': <String, dynamic>{'status': 'unsupported'},
        },
    };
  }

  String _readEvmCallBatchId(Object? rawParams) {
    final List<dynamic> params = _asList(rawParams);
    final Object? firstParam = params.isNotEmpty ? params.first : null;
    final Map<String, dynamic> request = _asMap(firstParam);
    return request.isEmpty
        ? _readString(firstParam)
        : _readString(request['id']);
  }

  void _rejectUnsupportedEvmCapabilities(Object? rawCapabilities) {
    final Map<String, dynamic> capabilities = _asMap(rawCapabilities);
    for (final MapEntry<String, dynamic> entry in capabilities.entries) {
      final Map<String, dynamic> capability = _asMap(entry.value);
      if (capability['optional'] == true) {
        continue;
      }
      throw _BridgeException(
        'Unsupported non-optional capability: ${entry.key}.',
        code: 5700,
      );
    }
  }

  Future<void> _verifyDappTransactionRisk({
    required EvmChainConfig chain,
    required List<String> addresses,
  }) async {
    final Result<void> result = await _transactionRiskGuard.checkAddresses(
      chain: _kytChainForEvmChain(chain),
      addresses: addresses,
    );
    result.when(
      success: (_) {},
      failure: (DexFailure failure) {
        final String? localized = dexServiceLocalizedMessageForError(
          failure.error,
          context.dexL10n,
        );
        throw _BridgeException(localized ?? failure.message);
      },
    );
  }

  @WalletVerificationRequired(
    WalletVerificationAction.dappSignMessage,
    timing: WalletVerificationTiming.beforeSigning,
  )
  Future<void> _verifyDappSignMessage() {
    return _verifyDappWalletAction(
      action: WalletVerificationAction.dappSignMessage,
      localizedReason: context.dexL10n.verifyToSignDappMessage,
    );
  }

  @WalletVerificationRequired(
    WalletVerificationAction.dappSendTransaction,
    timing: WalletVerificationTiming.beforeSigning,
  )
  Future<void> _verifyDappSendTransaction() {
    return _verifyDappWalletAction(
      action: WalletVerificationAction.dappSendTransaction,
      localizedReason: context.dexL10n.verifyToSendDappTransaction,
    );
  }

  Future<void> _verifyDappWalletAction({
    required WalletVerificationAction action,
    required String localizedReason,
  }) async {
    final String rejectedMessage = context.dexL10n.userRejectedRequest;
    final WalletLocalAuthResult authResult = await _verificationGate.verify(
      action: action,
      localizedReason: localizedReason,
    );
    if (!mounted) {
      throw _BridgeException(rejectedMessage, code: 4001);
    }
    if (!authResult.isAuthenticated) {
      throw _BridgeException(
        walletLocalAuthFailureMessage(context, authResult.failure),
        code: 4001,
      );
    }
  }

  Future<Object?> _handleEvmSwitchChain(Object? rawParams) async {
    final l10n = context.dexL10n;
    final EvmChainConfig chain = _requireSupportedEvmChain(rawParams);
    if (chain.key == _selectedEvmChainKey) {
      return null;
    }

    final bool approved = await _confirmWalletRequest(
      _WalletRequestDialogData(
        title: l10n.switchNetwork,
        summary: l10n.switchNetworkSummary,
        fields: <_WalletRequestField>[
          _WalletRequestField(label: l10n.dapp, value: _displayOrigin),
          _WalletRequestField(label: l10n.network, value: chain.displayName),
        ],
        warning: l10n.approveTrustedDappWarning,
      ),
    );
    if (!approved) {
      throw _BridgeException(l10n.userRejectedRequest, code: 4001);
    }

    setState(() {
      _selectedEvmChainKey = chain.key;
    });

    await _updateEvmProviderUserScript();
    await _syncEvmProviderState();
    return null;
  }

  Future<Object?> _handleEvmAddChain(Object? rawParams) async {
    _requireSupportedEvmChain(rawParams);
    return _handleEvmSwitchChain(rawParams);
  }

  Future<List<Map<String, dynamic>>> _handleEvmRequestPermissions(
    Object? rawParams,
  ) async {
    final List<dynamic> params = _asList(rawParams);
    final Map<String, dynamic> requested = _asMap(
      params.isNotEmpty ? params.first : null,
    );
    if (!requested.containsKey('eth_accounts')) {
      return <Map<String, dynamic>>[];
    }
    await _handleEvmRequestAccounts(prompt: true);
    return _handleEvmGetPermissions();
  }

  List<Map<String, dynamic>> _handleEvmGetPermissions() {
    final String origin = _currentDappOrigin;
    if (!_isEvmConnected ||
        _connectedEvmOrigin != origin ||
        !_trustedEvmOrigins.contains(origin)) {
      return <Map<String, dynamic>>[];
    }
    final EvmAccount? account = _cachedEvmAccounts[_selectedEvmChainKey];
    if (account == null) {
      return <Map<String, dynamic>>[];
    }
    return <Map<String, dynamic>>[
      <String, dynamic>{
        'invoker': origin,
        'parentCapability': 'eth_accounts',
        'caveats': <Map<String, dynamic>>[
          <String, dynamic>{
            'type': 'restrictReturnedAccounts',
            'value': <String>[account.address],
          },
        ],
      },
    ];
  }

  Future<dynamic> _forwardEvmRpc(String method, List<dynamic> params) async {
    final Uri uri = Uri.parse(_currentEvmChain.rpcUrl);
    final int id = _evmRpcRequestId++;
    final http.Response response = await _evmRpcHttpClient.post(
      uri,
      headers: const <String, String>{'Content-Type': 'application/json'},
      body: jsonEncode(<String, dynamic>{
        'jsonrpc': '2.0',
        'id': id,
        'method': method,
        'params': params,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _BridgeException(
        'RPC request failed with status ${response.statusCode}.',
      );
    }

    final dynamic decoded = jsonDecode(response.body);
    final Map<String, dynamic> payload = _asMap(decoded);
    final Map<String, dynamic> error = _asMap(payload['error']);
    if (error.isNotEmpty) {
      throw _BridgeException(
        _readString(error['message']).isNotEmpty
            ? _readString(error['message'])
            : 'RPC request failed.',
        code: error['code'] is num ? (error['code'] as num).toInt() : null,
        data: error['data'],
      );
    }
    return payload['result'];
  }

  void _ensureEvmConnected() {
    final l10n = context.dexL10n;
    final String origin = _currentDappOrigin;
    if (_isEvmConnected &&
        _connectedEvmOrigin == origin &&
        _trustedEvmOrigins.contains(origin)) {
      return;
    }
    throw _BridgeException(l10n.walletNotConnected, code: 4100);
  }

  Future<EvmAccount> _requireEvmAccount({required EvmChainConfig chain}) async {
    final l10n = context.dexL10n;
    final EvmAccount? account = await _resolveEvmAccount(chain: chain);
    if (account == null) {
      throw _BridgeException(l10n.localWalletUnavailable, code: 4100);
    }
    return account;
  }

  Future<EvmAccount?> _resolveEvmAccount({
    required EvmChainConfig chain,
  }) async {
    final EvmAccount? cached = _cachedEvmAccounts[chain.key];
    if (cached != null) {
      return cached;
    }

    final WalletCredential? credential = await _walletRepository
        .readWalletCredential();
    if (credential == null) {
      return null;
    }

    try {
      final EvmAccount account = switch (credential) {
        MnemonicWalletCredential(:final String mnemonic) =>
          await EvmAccount.fromMnemonic(mnemonic, chain: chain),
      };
      _cachedEvmAccounts[chain.key] = account;
      return account;
    } catch (_) {
      return null;
    }
  }

  bool _isForwardableEvmRpcMethod(String method) {
    return debugIsForwardableEvmRpcMethod(method);
  }

  EvmChainConfig _requireSupportedEvmChain(Object? rawParams) {
    final l10n = context.dexL10n;
    final List<dynamic> params = _asList(rawParams);
    final Map<String, dynamic> request = _asMap(
      params.isNotEmpty ? params.first : null,
    );
    final BigInt? chainId = _parseEvmChainId(request['chainId']);
    if (chainId == null) {
      throw _BridgeException(l10n.invalidTransactionPayload);
    }

    final EvmChainConfig? chain = EvmChainRegistry.resolveByChainId(
      chainId.toInt(),
    );
    if (chain != null) {
      return chain;
    }

    throw _BridgeException(l10n.requestedNetworkNotSupported, code: 4902);
  }

  BigInt? _parseEvmChainId(Object? value) {
    final String text = _readString(value);
    if (text.isEmpty) {
      return null;
    }
    if (text.startsWith('0x') || text.startsWith('0X')) {
      return _parseHexQuantity(text);
    }
    return BigInt.tryParse(text);
  }

  BigInt? _parseOptionalEvmChainId(Map<String, dynamic> tx, String key) {
    if (!_hasPresentValue(tx, key)) {
      return null;
    }
    final BigInt? value = _parseEvmChainId(tx[key]);
    if (value == null) {
      throw _BridgeException(context.dexL10n.invalidTransactionPayload);
    }
    return value;
  }

  BigInt? _parseHexQuantity(Object? value) {
    final String text = _readString(value);
    if (text.isEmpty) {
      return null;
    }
    final String normalized = text.startsWith('0x') || text.startsWith('0X')
        ? text.substring(2)
        : text;
    if (normalized.isEmpty || !RegExp(r'^[0-9a-fA-F]+$').hasMatch(normalized)) {
      return null;
    }
    return BigInt.parse(normalized, radix: 16);
  }

  BigInt? _parseOptionalHexQuantity(Map<String, dynamic> tx, String key) {
    if (!_hasPresentValue(tx, key)) {
      return null;
    }
    final BigInt? value = _parseHexQuantity(tx[key]);
    if (value == null) {
      throw _BridgeException(context.dexL10n.invalidTransactionPayload);
    }
    return value;
  }

  BigInt? _parseOptionalHexQuantityByKeys(
    Map<String, dynamic> tx,
    List<String> keys,
  ) {
    for (final String key in keys) {
      if (!_hasPresentValue(tx, key)) {
        continue;
      }
      final BigInt? value = _parseHexQuantity(tx[key]);
      if (value == null) {
        throw _BridgeException(context.dexL10n.invalidTransactionPayload);
      }
      return value;
    }
    return null;
  }

  EtherAmount? _parseWeiAmount(Object? value) {
    final BigInt? wei = _parseHexQuantity(value);
    return wei == null ? null : EtherAmount.inWei(wei);
  }

  EtherAmount? _parseOptionalWeiAmount(Map<String, dynamic> tx, String key) {
    if (!_hasPresentValue(tx, key)) {
      return null;
    }
    final EtherAmount? value = _parseWeiAmount(tx[key]);
    if (value == null) {
      throw _BridgeException(context.dexL10n.invalidTransactionPayload);
    }
    return value;
  }

  Uint8List? _parseHexBytesNullable(Object? value) {
    final String text = _readString(value);
    if (text.isEmpty) {
      return null;
    }
    final String normalized = text.startsWith('0x') || text.startsWith('0X')
        ? text.substring(2)
        : text;
    if (normalized.isEmpty || normalized.length.isOdd) {
      return null;
    }
    if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(normalized)) {
      return null;
    }

    final Uint8List bytes = Uint8List(normalized.length ~/ 2);
    for (int index = 0; index < normalized.length; index += 2) {
      bytes[index ~/ 2] = int.parse(
        normalized.substring(index, index + 2),
        radix: 16,
      );
    }
    return bytes;
  }

  Uint8List? _parseOptionalHexBytesByKeys(
    Map<String, dynamic> tx,
    List<String> keys,
  ) {
    for (final String key in keys) {
      if (!_hasPresentValue(tx, key)) {
        continue;
      }
      final String text = _readString(tx[key]);
      if (text == '0x' || text == '0X') {
        return Uint8List(0);
      }
      final Uint8List? value = _parseHexBytesNullable(tx[key]);
      if (value == null) {
        throw _BridgeException(context.dexL10n.invalidTransactionPayload);
      }
      return value;
    }
    return null;
  }

  bool _hasPresentValue(Map<String, dynamic> tx, String key) {
    return tx.containsKey(key) && _readString(tx[key]).isNotEmpty;
  }

  Uint8List _extractEvmMessageBytes(
    List<dynamic> params,
    String currentAddress,
  ) {
    if (params.length < 2) {
      return Uint8List(0);
    }

    final String first = _readString(params[0]);
    final String second = _readString(params[1]);
    final String normalizedAddress = currentAddress.toLowerCase();
    final String message = first.toLowerCase() == normalizedAddress
        ? second
        : second.toLowerCase() == normalizedAddress
        ? first
        : first;

    return _decodeEvmDataString(message);
  }

  Uint8List _decodeEvmDataString(String value) {
    final Uint8List? hexBytes = _parseHexBytesNullable(value);
    if (hexBytes != null) {
      return hexBytes;
    }
    return Uint8List.fromList(utf8.encode(value));
  }

  String _readString(Object? value) {
    if (value is String) {
      return value.trim();
    }
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  String _formatHexQuantity(BigInt value) {
    return '0x${value.toRadixString(16)}';
  }

  String _formatEvmValue(BigInt wei, String symbol) {
    final String amount = DexAmountUnits.baseUnitsToText(wei, decimals: 18);
    return '$amount $symbol';
  }

  _EvmTransactionPreview _buildEvmTransactionPreview({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EthereumAddress? toAddress,
    required BigInt? valueWei,
    required Uint8List? data,
  }) {
    final l10n = context.dexL10n;
    final List<_WalletRequestField> dappNetworkFields = _buildDappNetworkFields(
      network: chain.displayName,
    );
    final List<_WalletRequestField> baseFields = <_WalletRequestField>[
      ...dappNetworkFields,
      _WalletRequestField(label: l10n.address, value: account.address),
    ];
    final _EvmKnownContract? contract = _resolveEvmKnownContract(
      toAddress,
      chain,
    );
    final _EvmApproveCall? approveCall = _decodeEvmApproveCall(data);
    if (approveCall != null && toAddress != null) {
      final _EvmKnownContract? token = contract;
      final _EvmKnownContract? spender = _resolveEvmKnownContract(
        approveCall.spender,
        chain,
      );
      final bool isUnlimited = _isUnlimitedEvmApproval(approveCall.amount);
      final String tokenValue = token == null
          ? _formatShortAddress(toAddress.eip55With0x)
          : token.symbol;
      final String spenderValue = _formatApprovalSpenderValue(
        spender: spender,
        spenderAddress: approveCall.spender,
        method: 'approve',
      );
      return _EvmTransactionPreview(
        title: token == null
            ? l10n.approveTokenSpendingTitleUnknown
            : l10n.approveTokenSpendingTitle(token.symbol),
        summary: null,
        fields: <_WalletRequestField>[
          ...dappNetworkFields,
          _WalletRequestField(
            label: l10n.authorizationToken,
            value: tokenValue,
          ),
          _WalletRequestField(
            label: l10n.authorizationAmount,
            value: _formatTokenApprovalAmount(
              approveCall.amount,
              token: token,
              isUnlimited: isUnlimited,
            ),
          ),
          _WalletRequestField(
            label: l10n.authorizedContractAndMethod,
            value: spenderValue,
          ),
        ],
        warning: isUnlimited
            ? l10n.unlimitedApprovalWarning
            : l10n.tokenApprovalWarning,
      );
    }

    final bool isKnownSwapContract =
        contract?.kind == _EvmKnownContractKind.swapRouter ||
        _knownHskSwapHosts.contains(_currentUri.host.toLowerCase());
    if (isKnownSwapContract && data != null && data.isNotEmpty) {
      return _EvmTransactionPreview(
        title: l10n.confirmSwapTitle,
        summary: null,
        fields: <_WalletRequestField>[
          ...baseFields,
          if (contract != null)
            _WalletRequestField(
              label: l10n.swapContract,
              value: contract.displayName,
            ),
          if (toAddress != null)
            _WalletRequestField(
              label: l10n.contractAddress,
              value: toAddress.eip55With0x,
            ),
          if (valueWei != null && valueWei > BigInt.zero)
            _WalletRequestField(
              label: l10n.amount,
              value: _formatEvmValue(valueWei, chain.nativeSymbol),
            ),
          _WalletRequestField(
            label: l10n.method,
            value: _formatEvmMethodSelector(data),
          ),
        ],
        warning: l10n.swapTransactionWarning,
      );
    }

    return _EvmTransactionPreview(
      title: l10n.signAndSend,
      summary: data != null && data.isNotEmpty
          ? l10n.contractInteractionSummary
          : l10n.signAndSendSummaryEvm,
      fields: <_WalletRequestField>[
        ...baseFields,
        if (toAddress != null)
          _WalletRequestField(
            label: l10n.recipient,
            value: toAddress.eip55With0x,
          ),
        if (valueWei != null && valueWei > BigInt.zero)
          _WalletRequestField(
            label: l10n.amount,
            value: _formatEvmValue(valueWei, chain.nativeSymbol),
          ),
        if (data != null && data.isNotEmpty)
          _WalletRequestField(
            label: l10n.method,
            value: _formatEvmMethodSelector(data),
          ),
      ],
      warning: l10n.approveTrustedDappWarning,
    );
  }

  _EvmApproveCall? _decodeEvmApproveCall(Uint8List? data) {
    if (data == null || data.length < 68) {
      return null;
    }
    final String hex = _bytesToHex(data);
    if (!hex.startsWith(_erc20ApproveSelector)) {
      return null;
    }

    final String spenderWord = hex.substring(8, 72);
    final String amountWord = hex.substring(72, 136);
    final String spenderHex = spenderWord.substring(24);
    final BigInt amount = BigInt.parse(amountWord, radix: 16);
    final EthereumAddress spender = EthereumAddress.fromHex('0x$spenderHex');
    return _EvmApproveCall(spender: spender, amount: amount);
  }

  _EvmKnownContract? _resolveEvmKnownContract(
    EthereumAddress? address,
    EvmChainConfig chain,
  ) {
    if (address == null) {
      return null;
    }
    final String normalized = address.eip55With0x.toLowerCase();
    if (normalized == _permit2ContractAddress) {
      return const _EvmKnownContract.contract(
        displayName: 'Permit2',
        symbol: 'Permit2',
      );
    }
    if (chain.chainId == EvmChainRegistry.hskMainnet.chainId) {
      if (normalized == _hskUsdtContractAddress) {
        return const _EvmKnownContract.token(
          displayName: 'USDT',
          symbol: 'USDT',
          decimals: 6,
        );
      }
      if (normalized == _hskUsdcContractAddress) {
        return const _EvmKnownContract.token(
          displayName: 'USDC',
          symbol: 'USDC',
          decimals: 6,
        );
      }
    }
    if (chain.chainId == EvmChainRegistry.hskTestnet.chainId &&
        normalized == _hskTestnetUsdcContractAddress) {
      return const _EvmKnownContract.token(
        displayName: 'USDC',
        symbol: 'USDC',
        decimals: 6,
      );
    }
    return null;
  }

  String _formatApprovalSpenderValue({
    required _EvmKnownContract? spender,
    required EthereumAddress spenderAddress,
    required String method,
  }) {
    final String shortAddress = _formatShortAddress(spenderAddress.eip55With0x);
    final String contract = spender == null
        ? shortAddress
        : '${spender.displayName} $shortAddress';
    return '$contract / $method';
  }

  String _formatTokenApprovalAmount(
    BigInt amount, {
    required _EvmKnownContract? token,
    required bool isUnlimited,
  }) {
    if (isUnlimited) {
      return token == null
          ? context.dexL10n.unlimitedApproval
          : context.dexL10n.unlimitedTokenApproval(token.symbol);
    }
    if (token == null) {
      return amount.toString();
    }
    final String value = DexAmountUnits.baseUnitsToText(
      amount,
      decimals: token.decimals,
    );
    return '$value ${token.symbol}';
  }

  bool _isUnlimitedEvmApproval(BigInt amount) {
    return amount == (BigInt.one << 256) - BigInt.one;
  }

  String _formatEvmMethodSelector(Uint8List data) {
    if (data.length < 4) {
      return context.dexL10n.unknownMethod;
    }
    return '0x${_bytesToHex(data.sublist(0, 4))}';
  }

  List<_WalletRequestField> _buildBaseRequestFields({
    required String address,
    required String network,
  }) {
    final l10n = context.dexL10n;
    return <_WalletRequestField>[
      ..._buildDappNetworkFields(network: network),
      _WalletRequestField(label: l10n.address, value: address),
    ];
  }

  List<_WalletRequestField> _buildDappNetworkFields({required String network}) {
    final l10n = context.dexL10n;
    return <_WalletRequestField>[
      _WalletRequestField(label: l10n.dapp, value: _displayOrigin),
      _WalletRequestField(label: l10n.network, value: network),
    ];
  }

  String _buildMessageValue(List<int> messageBytes) {
    final l10n = context.dexL10n;
    final String text = utf8.decode(messageBytes, allowMalformed: true).trim();
    if (text.isEmpty) {
      return l10n.messageBytesValue(messageBytes.length);
    }

    final String preview = text.length > 160
        ? '${text.substring(0, 160)}...'
        : text;
    return preview;
  }

  String _bridgeErrorMessage(Object? error, {required String fallback}) {
    if (error is _BridgeException) {
      return error.message;
    }
    if (error is web3_rpc.RPCError && error.message.trim().isNotEmpty) {
      return error.message.trim();
    }
    final String message = _readString(error);
    return message.isEmpty ? fallback : message;
  }

  int? _bridgeErrorCode(Object? error) {
    if (error is _BridgeException) {
      return error.code;
    }
    if (error is web3_rpc.RPCError) {
      return error.errorCode;
    }
    return null;
  }

  Object? _bridgeErrorData(Object? error) {
    if (error is _BridgeException) {
      return error.data;
    }
    if (error is web3_rpc.RPCError) {
      return error.data;
    }
    return null;
  }

  Future<bool> _confirmWalletRequest(_WalletRequestDialogData request) async {
    if (!mounted) {
      return false;
    }

    final bool? result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return _WalletRequestDialog(request: request);
      },
    );

    return result ?? false;
  }

  Future<void> _onLeadingPressed() async {
    if (!mounted) {
      return;
    }

    Navigator.of(context).maybePop();
  }

  Future<void> _reload() async {
    if (!mounted) {
      return;
    }

    setState(() {
      _hasError = false;
      _progress = 0;
    });

    await _controller?.reload();
  }
}

class _BridgeException implements Exception {
  const _BridgeException(this.message, {this.code, this.data});

  final String message;
  final int? code;
  final Object? data;
}

class _EvmTransactionPreview {
  const _EvmTransactionPreview({
    required this.title,
    required this.summary,
    required this.fields,
    required this.warning,
  });

  final String title;
  final String? summary;
  final List<_WalletRequestField> fields;
  final String warning;

  _WalletRequestDialogData toDialogData() {
    return _WalletRequestDialogData(
      title: title,
      summary: summary,
      fields: fields,
      warning: warning,
    );
  }
}

class _EvmApproveCall {
  const _EvmApproveCall({required this.spender, required this.amount});

  final EthereumAddress spender;
  final BigInt amount;
}

enum _EvmKnownContractKind { token, swapRouter, contract }

class _EvmKnownContract {
  const _EvmKnownContract._({
    required this.displayName,
    required this.symbol,
    required this.decimals,
    required this.kind,
  });

  const _EvmKnownContract.token({
    required String displayName,
    required String symbol,
    required int decimals,
  }) : this._(
         displayName: displayName,
         symbol: symbol,
         decimals: decimals,
         kind: _EvmKnownContractKind.token,
       );

  const _EvmKnownContract.contract({
    required String displayName,
    required String symbol,
  }) : this._(
         displayName: displayName,
         symbol: symbol,
         decimals: 0,
         kind: _EvmKnownContractKind.contract,
       );

  final String displayName;
  final String symbol;
  final int decimals;
  final _EvmKnownContractKind kind;
}

class _WalletRequestDialogData {
  const _WalletRequestDialogData({
    required this.title,
    required this.summary,
    required this.fields,
    required this.warning,
  });

  final String title;
  final String? summary;
  final List<_WalletRequestField> fields;
  final String warning;
}

class _WalletRequestField {
  const _WalletRequestField({required this.label, required this.value});

  final String label;
  final String value;
}

class _WalletRequestDialog extends StatelessWidget {
  const _WalletRequestDialog({required this.request});

  final _WalletRequestDialogData request;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                request.title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111827),
                ),
              ),
              if (request.summary != null) ...<Widget>[
                const SizedBox(height: 8),
                Text(
                  request.summary!,
                  style: textTheme.bodyMedium?.copyWith(
                    height: 1.45,
                    color: const Color(0xFF4B5563),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              _WalletRequestDetailsCard(fields: request.fields),
              const SizedBox(height: 12),
              _WalletRequestWarning(text: request.warning),
              const SizedBox(height: 18),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(44),
                        side: const BorderSide(color: Color(0xFFD1D5DB)),
                        foregroundColor: const Color(0xFF111827),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(context.dexL10n.reject),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(44),
                        backgroundColor: const Color(0xFF111827),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(context.dexL10n.approve),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WalletRequestDetailsCard extends StatelessWidget {
  const _WalletRequestDetailsCard({required this.fields});

  final List<_WalletRequestField> fields;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (int index = 0; index < fields.length; index++) ...<Widget>[
            _WalletRequestFieldTile(field: fields[index]),
            if (index < fields.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(height: 1, color: Color(0xFFE5E7EB)),
              ),
          ],
        ],
      ),
    );
  }
}

class _WalletRequestFieldTile extends StatelessWidget {
  const _WalletRequestFieldTile({required this.field});

  final _WalletRequestField field;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          field.label,
          style: textTheme.labelMedium?.copyWith(
            color: const Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          field.value,
          style: textTheme.bodyMedium?.copyWith(
            height: 1.45,
            color: const Color(0xFF111827),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _WalletRequestWarning extends StatelessWidget {
  const _WalletRequestWarning({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFCD9BD)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(
              Icons.warning_amber_rounded,
              size: 18,
              color: Color(0xFFC2410C),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodySmall?.copyWith(
                height: 1.45,
                color: const Color(0xFF9A3412),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopIconButton extends StatelessWidget {
  const _TopIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(width: 28, height: 28, child: Icon(icon, size: 18)),
      ),
    );
  }
}

class _TopChip extends StatelessWidget {
  const _TopChip({required this.text, this.isMuted = false});

  final String text;
  final bool isMuted;

  @override
  Widget build(BuildContext context) {
    final Color bg = isMuted ? const Color(0xFFF1F1F1) : Colors.white;
    return Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF4F4F5)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrowserErrorView extends StatelessWidget {
  const _BrowserErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.wifi_off_outlined, size: 24),
            const SizedBox(height: 10),
            Text(
              context.dexL10n.pageLoadFailedRetry,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onRetry,
              child: Text(context.dexL10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

String buildDexEvmProviderInjectionScript(
  EvmChainConfig chain, {
  required String providerIconDataUrl,
}) {
  final String defaultChainId = jsonEncode(
    '0x${BigInt.from(chain.chainId).toRadixString(16)}',
  );
  final String providerIcon = jsonEncode(providerIconDataUrl);

  return '''
(() => {
  if (window.__dexEvmProviderInjected) {
    return;
  }
  window.__dexEvmProviderInjected = true;

  const BRIDGE_NAME = 'dex_evm_bridge';
  const BRIDGE_READY_EVENT = 'flutterInAppWebViewPlatformReady';
  const EIP6963_ANNOUNCE_EVENT = 'eip6963:announceProvider';
  const EIP6963_REQUEST_EVENT = 'eip6963:requestProvider';
  const DEFAULT_CHAIN_ID = $defaultChainId;
  const PROVIDER_ICON = $providerIcon;

  const createUuid = () => {
    if (
      window.crypto &&
      typeof window.crypto.randomUUID === 'function'
    ) {
      return window.crypto.randomUUID();
    }
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (char) => {
      const random = Math.floor(Math.random() * 16);
      const value = char === 'x' ? random : (random & 0x3) | 0x8;
      return value.toString(16);
    });
  };

  const waitForBridge = () => {
    if (
      window.flutter_inappwebview &&
      typeof window.flutter_inappwebview.callHandler === 'function'
    ) {
      return Promise.resolve();
    }

    return new Promise((resolve) => {
      const handleReady = () => {
        window.removeEventListener(BRIDGE_READY_EVENT, handleReady);
        resolve();
      };
      window.addEventListener(BRIDGE_READY_EVENT, handleReady, { once: true });
      setTimeout(resolve, 3000);
    });
  };

  const callNative = async (method, params) => {
    await waitForBridge();
    if (
      !window.flutter_inappwebview ||
      typeof window.flutter_inappwebview.callHandler !== 'function'
    ) {
      throw new Error('Wallet bridge unavailable');
    }

    const payload = JSON.stringify({ method, params });
    const response = await window.flutter_inappwebview.callHandler(
      BRIDGE_NAME,
      payload
    );
    const result = typeof response === 'string' ? JSON.parse(response) : response;

    if (!result || result.ok !== true) {
      const error = createProviderError(result);
      throw error;
    }

    return result.result;
  };

  const createProviderError = (result) => {
    const message =
      result && result.error ? String(result.error) : 'Wallet request failed';
    const code = result && result.code != null ? result.code : -32000;
    const error = new Error(message);
    error.name = 'ProviderRpcError';
    error.code = code;
    if (result && result.data != null) {
      error.data = result.data;
    }
    error.toString = () => message;
    return error;
  };

  class DexEthereumProvider {
    constructor() {
      this.isMetaMask = true;
      this.chainId = DEFAULT_CHAIN_ID;
      this.networkVersion = parseInt(DEFAULT_CHAIN_ID, 16).toString();
      this.selectedAddress = null;
      this.connected = true;
      this._accounts = [];
      this._events = new Map();
      this._metamask = {
        isUnlocked: async () => true,
      };
      this.providers = [this];
    }

    on(event, listener) {
      const listeners = this._events.get(event) || [];
      listeners.push(listener);
      this._events.set(event, listeners);
      return this;
    }

    addListener(event, listener) {
      return this.on(event, listener);
    }

    off(event, listener) {
      return this.removeListener(event, listener);
    }

    once(event, listener) {
      const wrapped = (payload) => {
        this.removeListener(event, wrapped);
        listener(payload);
      };
      return this.on(event, wrapped);
    }

    removeListener(event, listener) {
      const listeners = this._events.get(event) || [];
      this._events.set(
        event,
        listeners.filter((item) => item !== listener)
      );
      return this;
    }

    emit(event, payload) {
      const listeners = this._events.get(event) || [];
      for (const listener of listeners) {
        try {
          listener(payload);
        } catch (_) {}
      }
    }

    isConnected() {
      return this.connected;
    }

    async enable() {
      return this.request({ method: 'eth_requestAccounts' });
    }

    async request(payload) {
      const method = payload && payload.method ? payload.method : '';
      const params = payload && payload.params != null ? payload.params : [];
      const result = await callNative(method, params);

      switch (method) {
        case 'eth_requestAccounts':
          this._applyAccounts(result, true);
          break;
        case 'eth_accounts':
          this._applyAccounts(result, false);
          break;
        case 'wallet_requestPermissions': {
          const accounts = await callNative('eth_accounts', []);
          this._applyAccounts(accounts, true);
          break;
        }
        case 'eth_chainId':
          this._applyChainId(result, false);
          break;
        case 'wallet_switchEthereumChain':
        case 'wallet_addEthereumChain': {
          const requested =
            Array.isArray(params) && params[0] ? params[0].chainId : null;
          this._applyChainId(requested, true);
          break;
        }
        default:
          break;
      }

      return result;
    }

    send(input, callbackOrParams) {
      if (typeof input === 'string') {
        return this.request({
          method: input,
          params: Array.isArray(callbackOrParams) ? callbackOrParams : [],
        });
      }

      if (typeof callbackOrParams === 'function') {
        this.request(input || {})
          .then((result) => {
            callbackOrParams(null, {
              id: input && input.id,
              jsonrpc: '2.0',
              result,
            });
          })
          .catch((error) => {
            callbackOrParams(error, {
              id: input && input.id,
              jsonrpc: '2.0',
              error: {
                code: error && error.code,
                message: error && error.message,
                data: error && error.data,
              },
            });
          });
        return;
      }

      return this.request(input || {});
    }

    sendAsync(payload, callback) {
      return this.send(payload, callback);
    }

    syncState(state) {
      if (!state || typeof state !== 'object') {
        return;
      }
      if (Array.isArray(state.accounts)) {
        this._applyAccounts(state.accounts, false);
      }
      if (typeof state.chainId === 'string' && state.chainId) {
        this._applyChainId(state.chainId, false);
      }
    }

    _applyAccounts(accounts, emitEvent) {
      const nextAccounts = Array.isArray(accounts)
        ? accounts.filter((item) => typeof item === 'string')
        : [];
      const previous = JSON.stringify(this._accounts);
      this._accounts = nextAccounts;
      this.selectedAddress = nextAccounts.length > 0 ? nextAccounts[0] : null;

      if (previous !== JSON.stringify(nextAccounts)) {
        this.emit('accountsChanged', nextAccounts);
      }
    }

    _applyChainId(chainId, emitEvent) {
      if (typeof chainId !== 'string' || !chainId) {
        return;
      }
      this.chainId = chainId;
      this.networkVersion = parseInt(chainId, 16).toString();
      if (emitEvent) {
        this.emit('chainChanged', chainId);
      }
    }
  }

  const provider = new DexEthereumProvider();
  const providerInfo = Object.freeze({
    uuid: createUuid(),
    name: 'HashKey Wallet',
    icon: PROVIDER_ICON,
    rdns: 'com.dex.wallet',
  });
  const announceProvider = () => {
    window.dispatchEvent(
      new CustomEvent(EIP6963_ANNOUNCE_EVENT, {
        detail: Object.freeze({
          info: providerInfo,
          provider,
        }),
      })
    );
  };

  window.dexEthereum = provider;
  window.ethereum = provider;
  window.ethereum.providers = [provider];
  window.web3 = window.web3 || { currentProvider: provider };
  window.addEventListener(EIP6963_REQUEST_EVENT, announceProvider);
  announceProvider();
  window.dispatchEvent(new Event('ethereum#initialized'));
})();
''';
}

String _buildEvmProviderStateSyncScript({
  required String chainIdHex,
  required List<String> accounts,
}) {
  final String encodedChainId = jsonEncode(chainIdHex);
  final String encodedAccounts = jsonEncode(accounts);

  return '''
(() => {
  const provider = window.ethereum;
  if (!provider || typeof provider.syncState !== 'function') {
    return;
  }

  provider.syncState({
    chainId: $encodedChainId,
    accounts: $encodedAccounts,
  });
})();
''';
}
