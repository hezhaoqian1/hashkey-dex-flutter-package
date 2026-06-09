import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/solana_token_market_api.dart';

void main() {
  const String tokenAddress = 'EPjFWdd5AufqSSqeM2qN1xzybapC8G4wEGGkZwyTDt1v';

  test('SolanaTokenMarketApi maps token info response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/token/info');
          expect(options.data, <String, dynamic>{
            'chain': 'solana',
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

    final SolanaTokenMarketApi api = SolanaTokenMarketApi(client: client);
    final Result<SolanaTokenInfo> result = await api.fetchTokenInfo(
      tokenAddress,
    );

    expect(result, isA<Success<SolanaTokenInfo>>());
    final SolanaTokenInfo info = (result as Success<SolanaTokenInfo>).value;
    expect(info.tokenAddress, tokenAddress);
    expect(info.symbol, 'USDC');
    expect(info.name, 'USD Coin');
    expect(info.decimals, 6);
    expect(info.oracleAddress, 'oracle-usdc');
    expect(info.tokenIcon, 'https://cdn.example.com/usdc.png');
  });

  test('SolanaTokenMarketApi maps market batch response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(
            options.path,
            '/v1/dex_service/api/v1/third-party/market-data/batch',
          );
          expect(options.data, <String, dynamic>{
            'chain': 'solana',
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
                      'address': tokenAddress,
                      'price_usd': '0.9999',
                    },
                  ],
                },
              },
            ),
          );
        },
      ),
    );

    final SolanaTokenMarketApi api = SolanaTokenMarketApi(client: client);
    final Result<Map<String, Decimal>> result = await api.fetchPrices(<String>[
      tokenAddress,
    ]);

    expect(result, isA<Success<Map<String, Decimal>>>());
    final Map<String, Decimal> prices =
        (result as Success<Map<String, Decimal>>).value;
    expect(prices[tokenAddress], Decimal.parse('0.9999'));
  });

  test('SolanaTokenMarketApi maps token info batch response', () async {
    const String usdtAddress = 'Es9vMFrzaCERmJfrF4H2FYD4KCoNkY11McCe8BenwNYB';
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/token/info/batch');
          expect(options.data, <String, dynamic>{
            'chain': 'solana',
            'token_addresses': <String>[tokenAddress, usdtAddress],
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
                        'token_address': tokenAddress,
                        'token_symbol': 'USDC',
                        'token_name': 'USD Coin',
                        'decimals': 6,
                        'token_icon': 'https://cdn.example.com/usdc.png',
                      },
                    },
                    <String, dynamic>{
                      'token_address': usdtAddress,
                      'info': <String, dynamic>{
                        'token_address': usdtAddress,
                        'token_symbol': 'USDT',
                        'token_name': 'Tether USD',
                        'decimals': 6,
                        'token_icon': 'https://cdn.example.com/usdt.svg',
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

    final SolanaTokenMarketApi api = SolanaTokenMarketApi(client: client);
    final Result<Map<String, SolanaTokenInfo>> result = await api
        .fetchTokenInfos(<String>[tokenAddress, usdtAddress]);

    expect(result, isA<Success<Map<String, SolanaTokenInfo>>>());
    final Map<String, SolanaTokenInfo> infos =
        (result as Success<Map<String, SolanaTokenInfo>>).value;
    expect(infos.keys, <String>[tokenAddress, usdtAddress]);
    expect(infos[tokenAddress]?.symbol, 'USDC');
    expect(infos[usdtAddress]?.name, 'Tether USD');
    expect(infos[usdtAddress]?.tokenIcon, 'https://cdn.example.com/usdt.svg');
  });

  test(
    'SolanaTokenMarketApi returns failure on invalid token info payload',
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

      final SolanaTokenMarketApi api = SolanaTokenMarketApi(client: client);
      final Result<SolanaTokenInfo> result = await api.fetchTokenInfo(
        tokenAddress,
      );

      expect(result, isA<Failure<SolanaTokenInfo>>());
      final DexFailure failure = (result as Failure<SolanaTokenInfo>).failure;
      expect(failure.message, 'Invalid token info response payload.');
    },
  );

  test(
    'SolanaTokenMarketApi returns failure on invalid token info batch payload',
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

      final SolanaTokenMarketApi api = SolanaTokenMarketApi(client: client);
      final Result<Map<String, SolanaTokenInfo>> result = await api
          .fetchTokenInfos(<String>[tokenAddress]);

      expect(result, isA<Failure<Map<String, SolanaTokenInfo>>>());
      final DexFailure failure =
          (result as Failure<Map<String, SolanaTokenInfo>>).failure;
      expect(failure.message, 'Invalid token info batch response payload.');
    },
  );
}
