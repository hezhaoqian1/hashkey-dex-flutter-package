import 'dart:io' as io;
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:logarte/logarte.dart';

import 'http_config.dart';
import 'http_interceptors.dart';
import 'http_utils.dart';
import '../logging/dex_debug_console.dart';

final HttpClient http = HttpClient();

final class HttpClient extends DioForNative {
  factory HttpClient() {
    return _instance ??= HttpClient._(HttpConfig());
  }

  HttpClient._(this._config) {
    _applyConfig();
  }

  static HttpClient? _instance;

  HttpConfig _config;
  late Dio _refreshDio;

  static HttpClient configure(HttpConfig config) {
    final HttpClient client = HttpClient();
    client._config = config;
    client._applyConfig();
    return client;
  }

  void _applyConfig() {
    options = BaseOptions(
      baseUrl: _config.baseUrl,
      connectTimeout: _config.connectTimeout,
      receiveTimeout: _config.receiveTimeout,
      sendTimeout: _config.sendTimeout,
    );

    httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () => _buildHttpClient(),
    );

    _refreshDio = Dio(options);
    _refreshDio.httpClientAdapter = httpClientAdapter;

    final TokenRefresher refresher = TokenRefresher(
      dio: this,
      refreshDio: _refreshDio,
      config: _config,
    );

    interceptors.clear();
    interceptors.add(HeadersInterceptor(_config));
    interceptors.add(_DexDebugConsoleDioInterceptor());
    interceptors.add(ResponseInterceptor(_config, refresher));
    interceptors.add(LoggingInterceptor(_config));
  }

  io.HttpClient _buildHttpClient() {
    final io.SecurityContext context = io.SecurityContext(
      withTrustedRoots: true,
    );

    if (_config.clientCert != null && _config.clientKey != null) {
      context.useCertificateChainBytes(_config.clientCert!);
      context.usePrivateKeyBytes(_config.clientKey!);
    }

    for (final Uint8List cert in _config.trustedCerts) {
      context.setTrustedCertificatesBytes(cert);
    }

    final io.HttpClient client = io.HttpClient(context: context);

    if (_config.allowedFingerprints.isNotEmpty) {
      final Set<String> allowed = _config.allowedFingerprints
          .map((String value) => value.toLowerCase())
          .toSet();
      client.badCertificateCallback =
          (io.X509Certificate cert, String _, int _) {
            final String fingerprint = sha256Fingerprint(cert.der);
            return allowed.contains(fingerprint);
          };
    }

    return client;
  }
}

final class _DexDebugConsoleDioInterceptor extends Interceptor {
  _DexDebugConsoleDioInterceptor()
    : _delegate = LogarteDioInterceptor(DexDebugConsole.instance);

  final LogarteDioInterceptor _delegate;
  final Set<RequestOptions> _recordedRequests = <RequestOptions>{};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!DexDebugConsole.enabled) {
      return handler.next(options);
    }

    _recordedRequests.add(options);
    return _delegate.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (!DexDebugConsole.enabled ||
        !_recordedRequests.remove(response.requestOptions)) {
      return handler.next(response);
    }

    return _delegate.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (!DexDebugConsole.enabled ||
        !_recordedRequests.remove(err.requestOptions)) {
      return handler.next(err);
    }

    return _delegate.onError(err, handler);
  }
}
