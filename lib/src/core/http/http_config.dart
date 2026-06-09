import 'dart:typed_data';

import '../env/dex_environment.dart';
import 'http_utils.dart';

typedef HeadersProvider = Map<String, String> Function();
typedef TokenProvider = String Function();
typedef TokenUpdater = void Function(String accessToken, String refreshToken);
typedef TokenParser = TokenPair? Function(dynamic data);
typedef RefreshPayloadBuilder =
    Map<String, dynamic> Function(String refreshToken);

typedef AuthExpiredCallback = void Function();
typedef AuthRefreshingCallback = void Function();

final class HttpConfig {
  HttpConfig({
    String? baseUrl,
    this.connectTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 15),
    this.sendTimeout = const Duration(seconds: 15),
    this.headersProvider,
    this.accessTokenProvider,
    this.refreshTokenProvider,
    this.onTokenUpdated,
    this.onAuthExpired,
    this.onAuthRefreshing,
    String? refreshPath,
    this.refreshPayloadBuilder,
    this.tokenParser = defaultTokenParser,
    this.successCode = 200,
    this.tokenExpiredCodes = const <int>{-20003, 401},
    this.returnCodeKey = 'returnCode',
    this.returnDescKey = 'returnDesc',
    this.enableLogs = false,
    this.clientCert,
    this.clientKey,
    this.trustedCerts = const <Uint8List>[],
    this.allowedFingerprints = const <String>[],
  }) : baseUrl = baseUrl ?? DexEnvironment.current.apiBaseUrl,
       refreshPath = refreshPath ?? DexEnvironment.current.refreshPath;

  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;

  final HeadersProvider? headersProvider;
  final TokenProvider? accessTokenProvider;
  final TokenProvider? refreshTokenProvider;
  final TokenUpdater? onTokenUpdated;
  final AuthExpiredCallback? onAuthExpired;
  final AuthRefreshingCallback? onAuthRefreshing;

  final String refreshPath;
  final RefreshPayloadBuilder? refreshPayloadBuilder;
  final TokenParser tokenParser;

  final int successCode;
  final Set<int> tokenExpiredCodes;
  final String returnCodeKey;
  final String returnDescKey;

  final bool enableLogs;

  final Uint8List? clientCert;
  final Uint8List? clientKey;
  final List<Uint8List> trustedCerts;
  final List<String> allowedFingerprints;
}
