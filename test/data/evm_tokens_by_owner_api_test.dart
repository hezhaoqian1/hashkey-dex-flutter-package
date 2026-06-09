import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/evm_tokens_by_owner_api.dart';

void main() {
  const String owner = '0x1111111111111111111111111111111111111111';

  test('EvmTokensByOwnerApi maps holdings response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/token/by-owner');
          expect(options.data, <String, dynamic>{
            'chain': 'hashkey',
            'owner': owner,
            'include_zero_balances': false,
          });

          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'holdings': <Map<String, dynamic>>[
                    <String, dynamic>{
                      'token_symbol': 'HSK',
                      'token_name': 'HashKey',
                      'decimals': 18,
                      'amount': '1.25',
                      'is_native': true,
                    },
                    <String, dynamic>{
                      'token_address':
                          '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029',
                      'token_symbol': 'USDT',
                      'token_name': 'Tether USD',
                      'decimals': 6,
                      'amount': '42.5',
                      'oracle_addr': 'oracle-usdt',
                      'is_native': false,
                      'token_icon': 'https://cdn.example.com/usdt.png',
                      'price_usd': '1.02',
                      'value_usd': '43.35',
                      'source': 'hskswap',
                    },
                  ],
                },
              },
            ),
          );
        },
      ),
    );

    final EvmTokensByOwnerApi api = EvmTokensByOwnerApi(client: client);
    final Result<List<EvmOwnedToken>> result = await api.fetchTokensByOwner(
      chainKey: DexAssetChainKeys.hskMainnet,
      owner: owner,
    );

    expect(result, isA<Success<List<EvmOwnedToken>>>());
    final List<EvmOwnedToken> tokens =
        (result as Success<List<EvmOwnedToken>>).value;
    expect(tokens, hasLength(2));
    expect(tokens.first.isNative, isTrue);
    expect(tokens.first.amount, Decimal.parse('1.25'));
    expect(tokens.last.symbol, 'USDT');
    expect(tokens.last.amount, Decimal.parse('42.5'));
    expect(tokens.last.oracleAddress, 'oracle-usdt');
    expect(tokens.last.tokenIcon, 'https://cdn.example.com/usdt.png');
    expect(tokens.last.priceUsd, Decimal.parse('1.02'));
    expect(tokens.last.valueUsd, Decimal.parse('43.35'));
    expect(tokens.last.source, 'hskswap');
  });

  test('EvmTokensByOwnerApi returns failure on invalid payload', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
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

    final EvmTokensByOwnerApi api = EvmTokensByOwnerApi(client: client);
    final Result<List<EvmOwnedToken>> result = await api.fetchTokensByOwner(
      chainKey: DexAssetChainKeys.hskMainnet,
      owner: owner,
    );

    expect(result, isA<Failure<List<EvmOwnedToken>>>());
    final DexFailure failure = (result as Failure<List<EvmOwnedToken>>).failure;
    expect(failure.message, 'Invalid token holdings response payload.');
  });
}
