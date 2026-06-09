import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/http/dex_service_error_mapper.dart';
import 'package:dex/src/core/http/http_error.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/discovery/data/dapp_transaction_risk_guard.dart';

void main() {
  test('ApiDexDappTransactionRiskGuard posts batch KYT request', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.method, 'POST');
          expect(options.path, '/v1/dex_service/api/v1/kyt/batch');
          expect(options.data, <String, dynamic>{
            'providerKey': 'slowmist',
            'chain': 'hashkey',
            'addresses': <String>[
              '0x1111111111111111111111111111111111111111',
              '0x2222222222222222222222222222222222222222',
            ],
          });
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'items': <Map<String, dynamic>>[
                    <String, dynamic>{
                      'address': '0x1111111111111111111111111111111111111111',
                      'riskLevel': 'low',
                      'riskScore': 0,
                    },
                    <String, dynamic>{
                      'address': '0x2222222222222222222222222222222222222222',
                      'risk_level': 'medium',
                      'risk_score': 20,
                    },
                  ],
                },
              },
            ),
          );
        },
      ),
    );

    final ApiDexDappTransactionRiskGuard guard = ApiDexDappTransactionRiskGuard(
      client: client,
    );
    final Result<void> result = await guard.checkAddresses(
      chain: 'HashKey',
      addresses: const <String>[
        '0x1111111111111111111111111111111111111111',
        '0x2222222222222222222222222222222222222222',
        '0x1111111111111111111111111111111111111111',
        '',
      ],
    );

    expect(result, isA<Success<void>>());
  });

  test('ApiDexDappTransactionRiskGuard blocks high risk addresses', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              data: <String, dynamic>{
                'items': <Map<String, dynamic>>[
                  <String, dynamic>{
                    'address': '0x1111111111111111111111111111111111111111',
                    'riskLevel': 'high',
                    'riskScore': 90,
                  },
                ],
              },
            ),
          );
        },
      ),
    );

    final ApiDexDappTransactionRiskGuard guard = ApiDexDappTransactionRiskGuard(
      client: client,
    );
    final Result<void> result = await guard.checkAddresses(
      chain: 'hashkey',
      addresses: const <String>['0x1111111111111111111111111111111111111111'],
    );

    expect(result, isA<Failure<void>>());
    final DexFailure failure = (result as Failure<void>).failure;
    expect(failure.error, isA<HttpError>());
    expect((failure.error! as HttpError).code, dexServiceKytGuardBlockedCode);
  });

  test('ApiDexDappTransactionRiskGuard skips empty address batches', () async {
    bool requested = false;
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          requested = true;
          handler.resolve(Response<dynamic>(requestOptions: options));
        },
      ),
    );

    final ApiDexDappTransactionRiskGuard guard = ApiDexDappTransactionRiskGuard(
      client: client,
    );
    final Result<void> result = await guard.checkAddresses(
      chain: 'hashkey',
      addresses: const <String>['', '   '],
    );

    expect(result, isA<Success<void>>());
    expect(requested, isFalse);
  });
}
