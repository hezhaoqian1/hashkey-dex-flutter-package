import 'package:dio/dio.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/evm_token_info_api.dart';

void main() {
  const String chainKey = 'ethereum-mainnet';
  const String tokenAddress = '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48';

  test('EvmTokenInfoApi maps token info response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/token/info');
          expect(options.data, <String, dynamic>{
            'chain': 'ethereum',
            'token_address': tokenAddress,
          });
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'info': <String, dynamic>{
                    'token_address': tokenAddress,
                    'token_symbol': 'USDC',
                    'token_name': 'USD Coin',
                    'decimals': 6,
                    'oracle_addr': 'oracle-usdc',
                    'token_icon': 'https://cdn.example.com/usdc.png',
                  },
                },
              },
            ),
          );
        },
      ),
    );

    final EvmTokenInfoApi api = EvmTokenInfoApi(client: client);
    final Result<EvmTokenInfo> result = await api.fetchTokenInfo(
      chainKey: chainKey,
      tokenAddress: tokenAddress,
    );

    expect(result, isA<Success<EvmTokenInfo>>());
    final EvmTokenInfo info = (result as Success<EvmTokenInfo>).value;
    expect(info.tokenAddress, tokenAddress);
    expect(info.symbol, 'USDC');
    expect(info.name, 'USD Coin');
    expect(info.decimals, 6);
    expect(info.oracleAddress, 'oracle-usdc');
    expect(info.tokenIcon, 'https://cdn.example.com/usdc.png');
  });

  test('EvmTokenInfoApi maps hsk mainnet to hashkey for token info', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.data, <String, dynamic>{
            'chain': 'hashkey',
            'token_address': tokenAddress,
          });
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'info': <String, dynamic>{
                    'token_address': tokenAddress,
                    'token_symbol': 'USDT',
                    'token_name': 'Tether USD',
                    'decimals': 6,
                  },
                },
              },
            ),
          );
        },
      ),
    );

    final EvmTokenInfoApi api = EvmTokenInfoApi(client: client);
    final Result<EvmTokenInfo> result = await api.fetchTokenInfo(
      chainKey: DexAssetChainKeys.hskMainnet,
      tokenAddress: tokenAddress,
    );

    expect(result, isA<Success<EvmTokenInfo>>());
  });

  test('EvmTokenInfoApi maps token info batch response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/token/info/batch');
          expect(options.data, <String, dynamic>{
            'chain': 'hashkey',
            'token_addresses': <String>[tokenAddress],
          });
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'items': <Map<String, dynamic>>[
                    <String, dynamic>{
                      'token_address': tokenAddress,
                      'info': <String, dynamic>{
                        'token_address': tokenAddress.toLowerCase(),
                        'token_symbol': 'USDT',
                        'token_name': 'Tether USD',
                        'decimals': 6,
                      },
                    },
                  ],
                },
              },
            ),
          );
        },
      ),
    );

    final EvmTokenInfoApi api = EvmTokenInfoApi(client: client);
    final Result<Map<String, EvmTokenInfo>> result = await api.fetchTokenInfos(
      chainKey: DexAssetChainKeys.hskMainnet,
      tokenAddresses: <String>[tokenAddress],
    );

    expect(result, isA<Success<Map<String, EvmTokenInfo>>>());
    final Map<String, EvmTokenInfo> infos =
        (result as Success<Map<String, EvmTokenInfo>>).value;
    expect(infos[tokenAddress.toLowerCase()]?.symbol, 'USDT');
  });

  test('EvmTokenInfoApi maps market data batch response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(
            options.path,
            '/v1/dex_service/api/v1/third-party/market-data/batch',
          );
          expect(options.data, <String, dynamic>{
            'chain': 'hashkey',
            'addresses': <String>[tokenAddress],
          });
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'points': <Map<String, dynamic>>[
                    <String, dynamic>{
                      'address': tokenAddress.toLowerCase(),
                      'price_usd': '1.23',
                    },
                  ],
                },
              },
            ),
          );
        },
      ),
    );

    final EvmTokenInfoApi api = EvmTokenInfoApi(client: client);
    final Result<Map<String, Decimal>> result = await api.fetchPrices(
      chainKey: DexAssetChainKeys.hskMainnet,
      tokenAddresses: <String>[tokenAddress],
    );

    expect(result, isA<Success<Map<String, Decimal>>>());
    final Map<String, Decimal> prices =
        (result as Success<Map<String, Decimal>>).value;
    expect(prices[tokenAddress.toLowerCase()], Decimal.parse('1.23'));
  });

  test(
    'EvmTokenInfoApi returns failure on invalid token info payload',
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
                    data: <String, dynamic>{'data': <String, dynamic>{}},
                  ),
                );
              },
        ),
      );

      final EvmTokenInfoApi api = EvmTokenInfoApi(client: client);
      final Result<EvmTokenInfo> result = await api.fetchTokenInfo(
        chainKey: chainKey,
        tokenAddress: tokenAddress,
      );

      expect(result, isA<Failure<EvmTokenInfo>>());
      final DexFailure failure = (result as Failure<EvmTokenInfo>).failure;
      expect(failure.message, 'Invalid token info response payload.');
    },
  );
}
