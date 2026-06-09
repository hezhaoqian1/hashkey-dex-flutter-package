import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/discovery/data/dapp_link_access_guard.dart';

void main() {
  test('ApiDexDappLinkAccessGuard posts normalized domain', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.method, 'POST');
          expect(options.path, '/v1/misc-service/dapps/blacklist/check');
          expect(options.data, <String, dynamic>{'domain': 'app.uniswap.org'});
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'status': <String, dynamic>{'code': 0, 'message': 'OK'},
                'data': <String, dynamic>{
                  'is_blacklisted': false,
                  'matched_domain': '',
                  'matched_name': '',
                  'reason': '',
                },
              },
            ),
          );
        },
      ),
    );

    final ApiDexDappLinkAccessGuard guard = ApiDexDappLinkAccessGuard(
      client: client,
    );
    final Result<DexDappLinkAccessDecision> result = await guard.checkDomain(
      ' App.Uniswap.Org ',
    );

    expect(result, isA<Success<DexDappLinkAccessDecision>>());
    final DexDappLinkAccessDecision decision =
        (result as Success<DexDappLinkAccessDecision>).value;
    expect(decision.isAllowed, isTrue);
    expect(decision.isBlacklisted, isFalse);
  });

  test('ApiDexDappLinkAccessGuard maps blocked response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'status': <String, dynamic>{'code': 0, 'message': 'OK'},
                'data': <String, dynamic>{
                  'is_blacklisted': true,
                  'matched_domain': 'blocked.example',
                  'matched_name': 'Blocked',
                  'reason': 'Blocked by policy',
                },
              },
            ),
          );
        },
      ),
    );

    final ApiDexDappLinkAccessGuard guard = ApiDexDappLinkAccessGuard(
      client: client,
    );
    final Result<DexDappLinkAccessDecision> result = await guard.checkDomain(
      'blocked.example',
    );

    expect(result, isA<Success<DexDappLinkAccessDecision>>());
    final DexDappLinkAccessDecision decision =
        (result as Success<DexDappLinkAccessDecision>).value;
    expect(decision.isAllowed, isFalse);
    expect(decision.isBlacklisted, isTrue);
    expect(decision.matchedDomain, 'blocked.example');
    expect(decision.matchedName, 'Blocked');
    expect(decision.reason, 'Blocked by policy');
  });

  test(
    'ApiDexDappLinkAccessGuard returns failure on invalid payload',
    () async {
      final Dio client = Dio();
      client.interceptors.add(
        InterceptorsWrapper(
          onRequest:
              (RequestOptions options, RequestInterceptorHandler handler) {
                handler.resolve(
                  Response<dynamic>(
                    requestOptions: options,
                    statusCode: 200,
                    data: <String, dynamic>{
                      'status': <String, dynamic>{'code': 0, 'message': 'OK'},
                      'data': <String, dynamic>{},
                    },
                  ),
                );
              },
        ),
      );

      final ApiDexDappLinkAccessGuard guard = ApiDexDappLinkAccessGuard(
        client: client,
      );
      final Result<DexDappLinkAccessDecision> result = await guard.checkDomain(
        'app.uniswap.org',
      );

      expect(result, isA<Failure<DexDappLinkAccessDecision>>());
      final DexFailure failure =
          (result as Failure<DexDappLinkAccessDecision>).failure;
      expect(failure.message, 'Invalid dapp blacklist response payload.');
    },
  );
}
