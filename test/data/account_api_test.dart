import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/account/data/account_api.dart';
import 'package:dex/src/pages/account/data/login_response.dart';
import 'package:dex/src/pages/account/data/login_with_signature_request.dart';
import 'package:dex/src/pages/account/data/refresh_token_request.dart';

void main() {
  test('AccountApi maps login success payload', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'access_token': 'access',
                  'refresh_token': 'refresh',
                  'address': '0xabc',
                },
              },
            ),
          );
        },
      ),
    );

    final AccountApi api = AccountApi(client: client);
    final Result<LoginResponse> result = await api.loginWithSignature(
      const LoginWithSignatureRequest(
        address: '0xabc',
        msg: '0xabc\n1',
        signature: '0xsig',
        chain: 'hashkey',
      ),
    );

    expect(result, isA<Success<LoginResponse>>());
    final LoginResponse value = (result as Success<LoginResponse>).value;
    expect(value.accessToken, 'access');
    expect(value.refreshToken, 'refresh');
  });

  test('AccountApi surfaces business error from login payload', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'request_id': 'req-1',
                'status': <String, dynamic>{
                  'code': 1001,
                  'message': 'invalid address',
                },
              },
            ),
          );
        },
      ),
    );

    final AccountApi api = AccountApi(client: client);
    final Result<LoginResponse> result = await api.loginWithSignature(
      const LoginWithSignatureRequest(
        address: '0xabc',
        msg: '0xabc\n1',
        signature: '0xsig',
        chain: 'hashkey',
      ),
    );

    expect(result, isA<Failure<LoginResponse>>());
    final DexFailure failure = (result as Failure<LoginResponse>).failure;
    expect(failure.message, 'invalid address');
  });

  test('AccountApi surfaces business error from refresh payload', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'request_id': 'req-2',
                'status': <String, dynamic>{
                  'code': 401,
                  'message': 'token expired',
                },
              },
            ),
          );
        },
      ),
    );

    final AccountApi api = AccountApi(client: client);
    final Result<LoginResponse> result = await api.refreshToken(
      const RefreshTokenRequest(refreshToken: 'refresh'),
    );

    expect(result, isA<Failure<LoginResponse>>());
    final DexFailure failure = (result as Failure<LoginResponse>).failure;
    expect(failure.message, 'token expired');
  });

  test(
    'AccountApi surfaces region-blocked message from 451 response',
    () async {
      final Dio client = Dio();
      client.interceptors.add(
        InterceptorsWrapper(
          onRequest:
              (RequestOptions options, RequestInterceptorHandler handler) {
                handler.reject(
                  DioException(
                    requestOptions: options,
                    response: Response<dynamic>(
                      requestOptions: options,
                      statusCode: 451,
                      data: <String, dynamic>{
                        'code': 'REGION_BLOCKED',
                        'reason': 'geo_restricted',
                        'message':
                            'This service is unavailable in your region.',
                      },
                    ),
                    type: DioExceptionType.badResponse,
                  ),
                );
              },
        ),
      );

      final AccountApi api = AccountApi(client: client);
      final Result<LoginResponse> result = await api.loginWithSignature(
        const LoginWithSignatureRequest(
          address: '0xabc',
          msg: '0xabc\n1',
          signature: '0xsig',
          chain: 'hashkey',
        ),
      );

      expect(result, isA<Failure<LoginResponse>>());
      final DexFailure failure = (result as Failure<LoginResponse>).failure;
      expect(failure.message, 'This service is unavailable in your region.');
    },
  );
}
