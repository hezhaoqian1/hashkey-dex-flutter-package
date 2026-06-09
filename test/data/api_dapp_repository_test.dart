import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/discovery/data/api_dapp_repository.dart';
import 'package:dex/src/pages/discovery/data/dapp_model.dart';

void main() {
  test('ApiDexDappRepository maps dapp list response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.method, 'GET');
          expect(options.path, '/v1/misc-service/dapps/list');
          expect(options.queryParameters, isEmpty);
          expect(options.responseType, ResponseType.plain);
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data:
                  '{"status":{"code":0,"message":"OK"},'
                  '"data":{"dapps":[{'
                  '"name":"Uniswap",'
                  '"link":"https://app.uniswap.org",'
                  '"icon":"https://app.uniswap.org/favicon.ico",'
                  '"description":"A decentralized exchange for swapping ERC-20 tokens."'
                  '},{'
                  '"name":"Jupiter",'
                  '"link":"https://jup.ag",'
                  '"icon":"https://jup.ag/favicon.ico",'
                  '"description":"Solana swap aggregator."'
                  '}]}}',
            ),
          );
        },
      ),
    );

    final ApiDexDappRepository repository = ApiDexDappRepository(
      client: client,
    );
    final Result<List<DexDapp>> result = await repository.fetchDapps();

    expect(result, isA<Success<List<DexDapp>>>());
    final List<DexDapp> dapps = (result as Success<List<DexDapp>>).value;
    expect(dapps, hasLength(1));
    expect(dapps.first.id, 'dapp_app_uniswap_org');
    expect(dapps.first.name, 'Uniswap');
    expect(dapps.first.url, 'https://app.uniswap.org');
    expect(dapps.first.iconUrl, 'https://app.uniswap.org/favicon.ico');
    expect(
      dapps.first.description,
      'A decentralized exchange for swapping ERC-20 tokens.',
    );
  });

  test('ApiDexDappRepository filters Solana dapps from response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data:
                  '{"status":{"code":0,"message":"OK"},'
                  '"data":{"dapps":[{'
                  '"name":"Raydium",'
                  '"link":"https://raydium.io",'
                  '"description":"Solana AMM."'
                  '},{'
                  '"name":"HashKeyDex",'
                  '"link":"https://web-production-3027c.up.railway.app/",'
                  '"description":"HashKeyDex trading interface."'
                  '}]}}',
            ),
          );
        },
      ),
    );

    final ApiDexDappRepository repository = ApiDexDappRepository(
      client: client,
    );
    final Result<List<DexDapp>> result = await repository.fetchDapps();

    expect(result, isA<Success<List<DexDapp>>>());
    final List<DexDapp> dapps = (result as Success<List<DexDapp>>).value;
    expect(dapps, hasLength(1));
    expect(dapps.single.name, 'HashKeyDex');
  });

  test('ApiDexDappRepository returns failure on invalid payload', () async {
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
                'data': <String, dynamic>{},
              },
            ),
          );
        },
      ),
    );

    final ApiDexDappRepository repository = ApiDexDappRepository(
      client: client,
    );
    final Result<List<DexDapp>> result = await repository.fetchDapps();

    expect(result, isA<Failure<List<DexDapp>>>());
    final DexFailure failure = (result as Failure<List<DexDapp>>).failure;
    expect(failure.message, 'Invalid dapp response payload.');
  });

  test('ApiDexDappRepository surfaces region restriction message', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response<dynamic>(
                requestOptions: options,
                statusCode: 451,
                data:
                    '{ "code": "REGION_BLOCKED", '
                    '"reason": "geo_restricted", '
                    '"message": "This service is unavailable in your region.", }',
              ),
              type: DioExceptionType.badResponse,
            ),
          );
        },
      ),
    );

    final ApiDexDappRepository repository = ApiDexDappRepository(
      client: client,
    );
    final Result<List<DexDapp>> result = await repository.fetchDapps();

    expect(result, isA<Failure<List<DexDapp>>>());
    final DexFailure failure = (result as Failure<List<DexDapp>>).failure;
    expect(failure.message, 'This service is unavailable in your region.');
  });
}
