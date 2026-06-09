import 'dart:async';

import 'package:dio/dio.dart';

import '../logging/dex_logger.dart';
import 'http_config.dart';
import 'http_error.dart';
import 'http_utils.dart';

const String _authRetryAttemptedKey = 'dex.auth.retry_attempted';

final class HeadersInterceptor extends Interceptor {
  HeadersInterceptor(this._config);

  final HttpConfig _config;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final HeadersProvider? headersProvider = _config.headersProvider;
    if (headersProvider != null) {
      options.headers.addAll(headersProvider());
    }

    String token = '';
    final TokenProvider? tokenProvider = _config.accessTokenProvider;
    if (tokenProvider != null) {
      token = tokenProvider().trim();
      if (token.isEmpty) {
        options.headers.remove('Authorization');
      } else {
        options.headers['Authorization'] = token;
      }
    }

    handler.next(options);
  }
}

final class ResponseInterceptor extends Interceptor {
  ResponseInterceptor(this._config, this._refresher);

  final HttpConfig _config;
  final TokenRefresher _refresher;

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    final int? code = readReturnCode(response.data, _config.returnCodeKey);
    final String? message = readReturnMessage(
      response.data,
      _config.returnDescKey,
    );

    if (_isSuccessCode(code)) {
      handler.next(response);
      return;
    }

    final Response<dynamic>? retry = await _recoverIfNeeded(
      response.requestOptions,
      response,
    );
    if (retry != null) {
      handler.resolve(retry);
      return;
    }

    handler.reject(
      DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: HttpError(
          message: message ?? 'Request failed',
          code: code,
          data: response.data,
        ),
        type: DioExceptionType.badResponse,
      ),
    );
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final Response<dynamic>? retry = await _recoverIfNeeded(
      err.requestOptions,
      err.response,
    );
    if (retry != null) {
      handler.resolve(retry);
      return;
    }

    handler.next(err);
  }

  Future<Response<dynamic>?> _recoverIfNeeded(
    RequestOptions options,
    Response<dynamic>? response,
  ) async {
    if (!_shouldRecover(options, response)) {
      return null;
    }

    final bool refreshed = await _refresher.refresh();
    if (!refreshed) {
      _config.onAuthExpired?.call();
      return null;
    }

    try {
      return await _refresher.retry(options);
    } catch (_) {
      return null;
    }
  }

  bool _isSuccessCode(int? code) {
    return code == null || code == 0 || code == _config.successCode;
  }

  bool _shouldRecover(RequestOptions options, Response<dynamic>? response) {
    if (_isRefreshRequest(options) || _wasRetried(options)) {
      return false;
    }
    return _isAuthError(response);
  }

  bool _isRefreshRequest(RequestOptions options) {
    final String path = options.uri.path;
    return path == _config.refreshPath || path.endsWith(_config.refreshPath);
  }

  bool _wasRetried(RequestOptions options) {
    return options.extra[_authRetryAttemptedKey] == true;
  }

  bool _isAuthError(Response<dynamic>? response) {
    if (response == null) {
      return false;
    }

    final int? code = readReturnCode(response.data, _config.returnCodeKey);
    if (code != null && _config.tokenExpiredCodes.contains(code)) {
      return true;
    }

    final int? statusCode = response.statusCode;
    if (statusCode != null && _config.tokenExpiredCodes.contains(statusCode)) {
      return true;
    }
    return false;
  }
}

final class LoggingInterceptor extends Interceptor {
  LoggingInterceptor(this._config);

  final HttpConfig _config;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_config.enableLogs) {
      final logger = DexLogger.logger('http');
      logger.fine('request ${options.method} ${options.uri}');
      logger.fine('headers ${options.headers}');
      logger.fine('data ${encodeJson(options.data)}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (_config.enableLogs) {
      final logger = DexLogger.logger('http');
      logger.fine(
        'response ${response.statusCode} ${response.requestOptions.uri}',
      );
      logger.fine('data ${encodeJson(response.data)}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_config.enableLogs) {
      final logger = DexLogger.logger('http');
      logger.warning('error ${err.type} ${err.requestOptions.uri}', err);
      if (err.response != null) {
        logger.warning('data ${encodeJson(err.response?.data)}');
      }
    }
    handler.next(err);
  }
}

final class TokenRefresher {
  TokenRefresher({
    required Dio dio,
    required Dio refreshDio,
    required HttpConfig config,
  }) : _dio = dio,
       _refreshDio = refreshDio,
       _config = config;

  final Dio _dio;
  final Dio _refreshDio;
  final HttpConfig _config;

  Completer<bool>? _refreshing;

  Future<bool> refresh() async {
    if (_refreshing != null) {
      return _refreshing!.future;
    }

    final TokenProvider? refreshTokenProvider = _config.refreshTokenProvider;
    final String refreshToken = refreshTokenProvider?.call() ?? '';
    if (refreshToken.isEmpty) {
      return false;
    }

    _config.onAuthRefreshing?.call();
    final Completer<bool> completer = Completer<bool>();
    _refreshing = completer;

    try {
      final Map<String, dynamic> payload =
          _config.refreshPayloadBuilder?.call(refreshToken) ??
          <String, dynamic>{'refresh_token': refreshToken};

      final Response<dynamic> response = await _refreshDio.post<dynamic>(
        _config.refreshPath,
        data: payload,
      );

      final TokenPair? pair = _config.tokenParser(response.data);
      if (pair == null) {
        throw StateError('Token parse failed');
      }

      _config.onTokenUpdated?.call(pair.accessToken, pair.refreshToken);
      completer.complete(true);
      return true;
    } catch (_) {
      completer.complete(false);
      return false;
    } finally {
      _refreshing = null;
    }
  }

  Future<Response<dynamic>> retry(RequestOptions options) {
    final Map<String, dynamic> headers = Map<String, dynamic>.from(
      options.headers,
    )..remove('Authorization');
    final Map<String, dynamic> extra = Map<String, dynamic>.from(options.extra)
      ..[_authRetryAttemptedKey] = true;

    return _dio.request<dynamic>(
      options.path,
      data: options.data,
      queryParameters: options.queryParameters,
      cancelToken: options.cancelToken,
      onReceiveProgress: options.onReceiveProgress,
      onSendProgress: options.onSendProgress,
      options: Options(
        method: options.method,
        headers: headers,
        extra: extra,
        responseType: options.responseType,
        contentType: options.contentType,
        sendTimeout: options.sendTimeout,
        receiveTimeout: options.receiveTimeout,
        followRedirects: options.followRedirects,
        validateStatus: options.validateStatus,
        receiveDataWhenStatusError: options.receiveDataWhenStatusError,
        listFormat: options.listFormat,
      ),
    );
  }
}
