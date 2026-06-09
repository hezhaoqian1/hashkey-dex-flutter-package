import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/http/http_config.dart';
import 'package:dex/src/core/http/http_interceptors.dart';

void main() {
  test(
    'http layer refreshes expired token after 401 and retries once',
    () async {
      String accessToken = 'expired-access';
      String refreshToken = 'refresh-token';
      int refreshCalls = 0;
      int protectedCalls = 0;

      final Dio client = Dio(
        BaseOptions(baseUrl: 'https://api.example.invalid'),
      );
      final Dio refreshClient = Dio(
        BaseOptions(baseUrl: 'https://api.example.invalid'),
      );

      client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
        protectedCalls += 1;
        final String? authorization =
            options.headers['Authorization'] as String?;
        if (authorization == 'expired-access') {
          return _jsonResponse(401, <String, dynamic>{
            'status': <String, dynamic>{
              'code': -20003,
              'message': 'user not logged in',
            },
          });
        }

        expect(authorization, 'fresh-access');
        expect(options.extra['dex.auth.retry_attempted'], isTrue);
        return _jsonResponse(200, <String, dynamic>{
          'data': <String, dynamic>{'holdings': <Object>[]},
        });
      });

      refreshClient.httpClientAdapter = _TestAdapter((
        RequestOptions options,
      ) async {
        refreshCalls += 1;
        expect(options.path, '/v1/account/auth/refresh');
        expect(options.data, <String, dynamic>{
          'refresh_token': 'refresh-token',
        });
        return _jsonResponse(200, <String, dynamic>{
          'data': <String, dynamic>{
            'access_token': 'fresh-access',
            'refresh_token': 'fresh-refresh',
          },
        });
      });

      final HttpConfig config = HttpConfig(
        accessTokenProvider: () => accessToken,
        refreshTokenProvider: () => refreshToken,
        onTokenUpdated: (String nextAccessToken, String nextRefreshToken) {
          accessToken = nextAccessToken;
          refreshToken = nextRefreshToken;
        },
      );
      final TokenRefresher refresher = TokenRefresher(
        dio: client,
        refreshDio: refreshClient,
        config: config,
      );
      client.interceptors.add(HeadersInterceptor(config));
      client.interceptors.add(ResponseInterceptor(config, refresher));

      final Response<dynamic> response = await client.post<dynamic>(
        '/v1/dex_service/api/v1/token/by-owner',
        data: <String, dynamic>{'chain': 'solana'},
      );

      expect(response.statusCode, 200);
      expect(protectedCalls, 2);
      expect(refreshCalls, 1);
      expect(accessToken, 'fresh-access');
      expect(refreshToken, 'fresh-refresh');
    },
  );

  test('http layer refreshes only once for concurrent 401 responses', () async {
    String accessToken = 'expired-access';
    String refreshToken = 'refresh-token';
    int refreshCalls = 0;
    final Completer<void> releaseRefresh = Completer<void>();

    final Dio client = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );
    final Dio refreshClient = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );

    client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
      final String? authorization = options.headers['Authorization'] as String?;
      if (authorization == 'expired-access') {
        return _jsonResponse(401, <String, dynamic>{
          'status': <String, dynamic>{
            'code': -20003,
            'message': 'user not logged in',
          },
        });
      }

      expect(authorization, 'fresh-access');
      return _jsonResponse(200, <String, dynamic>{
        'data': <String, dynamic>{'holdings': <Object>[]},
      });
    });

    refreshClient.httpClientAdapter = _TestAdapter((
      RequestOptions options,
    ) async {
      refreshCalls += 1;
      await releaseRefresh.future;
      return _jsonResponse(200, <String, dynamic>{
        'data': <String, dynamic>{
          'access_token': 'fresh-access',
          'refresh_token': 'fresh-refresh',
        },
      });
    });

    final HttpConfig config = HttpConfig(
      accessTokenProvider: () => accessToken,
      refreshTokenProvider: () => refreshToken,
      onTokenUpdated: (String nextAccessToken, String nextRefreshToken) {
        accessToken = nextAccessToken;
        refreshToken = nextRefreshToken;
      },
    );
    final TokenRefresher refresher = TokenRefresher(
      dio: client,
      refreshDio: refreshClient,
      config: config,
    );
    client.interceptors.add(HeadersInterceptor(config));
    client.interceptors.add(ResponseInterceptor(config, refresher));

    final Future<Response<dynamic>> first = client.post<dynamic>(
      '/v1/dex_service/api/v1/token/by-owner',
      data: <String, dynamic>{'owner': 'wallet-a'},
    );
    final Future<Response<dynamic>> second = client.post<dynamic>(
      '/v1/dex_service/api/v1/token/by-owner',
      data: <String, dynamic>{'owner': 'wallet-b'},
    );

    await Future<void>.delayed(const Duration(milliseconds: 10));
    releaseRefresh.complete();

    final List<Response<dynamic>> responses =
        await Future.wait<Response<dynamic>>(<Future<Response<dynamic>>>[
          first,
          second,
        ]);

    expect(responses, hasLength(2));
    expect(refreshCalls, 1);
  });

  test('http layer expires auth when refresh fails', () async {
    String accessToken = 'expired-access';
    String refreshToken = 'refresh-token';
    int authExpiredCalls = 0;
    int protectedCalls = 0;

    final Dio client = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );
    final Dio refreshClient = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );

    client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
      protectedCalls += 1;
      return _jsonResponse(401, <String, dynamic>{
        'status': <String, dynamic>{
          'code': -20003,
          'message': 'user not logged in',
        },
      });
    });

    refreshClient.httpClientAdapter = _TestAdapter((
      RequestOptions options,
    ) async {
      return _jsonResponse(200, <String, dynamic>{
        'status': <String, dynamic>{'code': 401, 'message': 'token expired'},
      });
    });

    final HttpConfig config = HttpConfig(
      accessTokenProvider: () => accessToken,
      refreshTokenProvider: () => refreshToken,
      onAuthExpired: () {
        authExpiredCalls += 1;
      },
      onTokenUpdated: (String nextAccessToken, String nextRefreshToken) {
        accessToken = nextAccessToken;
        refreshToken = nextRefreshToken;
      },
    );
    final TokenRefresher refresher = TokenRefresher(
      dio: client,
      refreshDio: refreshClient,
      config: config,
    );
    client.interceptors.add(HeadersInterceptor(config));
    client.interceptors.add(ResponseInterceptor(config, refresher));

    await expectLater(
      client.post<dynamic>(
        '/v1/dex_service/api/v1/token/by-owner',
        data: <String, dynamic>{'owner': 'wallet-a'},
      ),
      throwsA(isA<DioException>()),
    );

    expect(protectedCalls, 1);
    expect(authExpiredCalls, 1);
  });

  test('http layer treats nested status code 0 as success', () async {
    final Dio client = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );
    final Dio refreshClient = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );

    client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
      return _jsonResponse(200, <String, dynamic>{
        'request_id': 'req-1',
        'status': <String, dynamic>{'code': '0', 'message': 'OK'},
        'data': <String, dynamic>{
          'access_token': 'fresh-access',
          'refresh_token': 'fresh-refresh',
        },
      });
    });

    final HttpConfig config = HttpConfig();
    final TokenRefresher refresher = TokenRefresher(
      dio: client,
      refreshDio: refreshClient,
      config: config,
    );
    client.interceptors.add(ResponseInterceptor(config, refresher));

    final Response<dynamic> response = await client.post<dynamic>(
      '/v1/account/auth/login',
      data: <String, dynamic>{'address': 'wallet-a'},
    );

    expect(response.statusCode, 200);
    expect(
      response.data,
      containsPair('status', <String, dynamic>{'code': '0', 'message': 'OK'}),
    );
  });

  test(
    'http layer treats plain JSON body with nested status code 0 as success',
    () async {
      final Dio client = Dio(
        BaseOptions(baseUrl: 'https://api.example.invalid'),
      );
      final Dio refreshClient = Dio(
        BaseOptions(baseUrl: 'https://api.example.invalid'),
      );

      client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
        return ResponseBody.fromString(
          jsonEncode(<String, dynamic>{
            'request_id': 'req-plain-1',
            'status': <String, dynamic>{'code': '0', 'message': 'OK'},
            'data': <String, dynamic>{
              'access_token': 'fresh-access',
              'refresh_token': 'fresh-refresh',
            },
          }),
          200,
          headers: <String, List<String>>{
            Headers.contentTypeHeader: <String>[Headers.jsonContentType],
          },
        );
      });

      final HttpConfig config = HttpConfig();
      final TokenRefresher refresher = TokenRefresher(
        dio: client,
        refreshDio: refreshClient,
        config: config,
      );
      client.interceptors.add(ResponseInterceptor(config, refresher));

      final Response<String> response = await client.get<String>(
        '/v1/account/auth/login',
        options: Options(responseType: ResponseType.plain),
      );

      expect(response.statusCode, 200);
      expect(response.data, contains('"code":"0"'));
    },
  );

  test('http layer omits auth header when current token is empty', () async {
    final Dio client = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );

    client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
      expect(options.headers.containsKey('Authorization'), isFalse);
      return _jsonResponse(200, <String, dynamic>{
        'status': <String, dynamic>{'code': 0, 'message': 'OK'},
        'data': <String, dynamic>{},
      });
    });

    final HttpConfig config = HttpConfig(accessTokenProvider: () => '');
    client.interceptors.add(HeadersInterceptor(config));

    final Response<dynamic> response = await client.get<dynamic>(
      '/v1/misc-service/dapps/list',
    );

    expect(response.statusCode, 200);
  });

  test('http layer does not refresh from message-only auth failure', () async {
    String accessToken = 'expired-access';
    String refreshToken = 'refresh-token';
    int refreshCalls = 0;
    int protectedCalls = 0;

    final Dio client = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );
    final Dio refreshClient = Dio(
      BaseOptions(baseUrl: 'https://api.example.invalid'),
    );

    client.httpClientAdapter = _TestAdapter((RequestOptions options) async {
      protectedCalls += 1;
      return _jsonResponse(400, <String, dynamic>{
        'status': <String, dynamic>{'message': 'invalid or expired user token'},
      });
    });

    refreshClient.httpClientAdapter = _TestAdapter((
      RequestOptions options,
    ) async {
      refreshCalls += 1;
      return _jsonResponse(200, <String, dynamic>{
        'data': <String, dynamic>{
          'access_token': 'fresh-access',
          'refresh_token': 'fresh-refresh',
        },
      });
    });

    final HttpConfig config = HttpConfig(
      accessTokenProvider: () => accessToken,
      refreshTokenProvider: () => refreshToken,
      onTokenUpdated: (String nextAccessToken, String nextRefreshToken) {
        accessToken = nextAccessToken;
        refreshToken = nextRefreshToken;
      },
    );
    final TokenRefresher refresher = TokenRefresher(
      dio: client,
      refreshDio: refreshClient,
      config: config,
    );
    client.interceptors.add(HeadersInterceptor(config));
    client.interceptors.add(ResponseInterceptor(config, refresher));

    await expectLater(
      client.post<dynamic>(
        '/v1/dex_service/custody/withdrawals',
        queryParameters: const <String, dynamic>{'stage': 'build'},
        data: <String, dynamic>{'chain': 'solana'},
      ),
      throwsA(isA<DioException>()),
    );

    expect(protectedCalls, 1);
    expect(refreshCalls, 0);
    expect(accessToken, 'expired-access');
    expect(refreshToken, 'refresh-token');
  });
}

final class _TestAdapter implements HttpClientAdapter {
  _TestAdapter(this._handler);

  final Future<ResponseBody> Function(RequestOptions options) _handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return _handler(options);
  }
}

ResponseBody _jsonResponse(int statusCode, Object data) {
  return ResponseBody.fromString(
    jsonEncode(data),
    statusCode,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>[Headers.jsonContentType],
    },
  );
}
