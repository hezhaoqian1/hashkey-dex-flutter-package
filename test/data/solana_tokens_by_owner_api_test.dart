import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/solana_tokens_by_owner_api.dart';

void main() {
  const String owner = '11111111111111111111111111111111';

  test('SolanaTokensByOwnerApi maps holdings response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/token/by-owner');
          expect(options.data, <String, dynamic>{
            'chain': 'solana',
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
                      'token_address':
                          'So11111111111111111111111111111111111111112',
                      'token_symbol': 'SOL',
                      'token_name': 'Solana',
                      'decimals': 9,
                      'amount': '1.250000001',
                      'is_native': true,
                    },
                    <String, dynamic>{
                      'token_address':
                          'Es9vMFrzaCERmJfrF4H2fSeDsWohZ6bMUiP2f4jKf8x',
                      'token_symbol': 'USDT',
                      'token_name': 'Tether USD',
                      'decimals': 6,
                      'amount': '42.5',
                      'oracle_addr': 'oracle-usdt',
                      'is_native': false,
                    },
                  ],
                },
              },
            ),
          );
        },
      ),
    );

    final SolanaTokensByOwnerApi api = SolanaTokensByOwnerApi(client: client);
    final Result<List<SolanaOwnedToken>> result = await api.fetchTokensByOwner(
      owner,
    );

    expect(result, isA<Success<List<SolanaOwnedToken>>>());
    final List<SolanaOwnedToken> tokens =
        (result as Success<List<SolanaOwnedToken>>).value;
    expect(tokens, hasLength(2));
    expect(tokens.first.isNative, isTrue);
    expect(tokens.first.amount, Decimal.parse('1.250000001'));
    expect(tokens.last.symbol, 'USDT');
    expect(tokens.last.amount, Decimal.parse('42.5'));
    expect(tokens.last.oracleAddress, 'oracle-usdt');
  });

  test('SolanaTokensByOwnerApi returns failure on invalid payload', () async {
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

    final SolanaTokensByOwnerApi api = SolanaTokensByOwnerApi(client: client);
    final Result<List<SolanaOwnedToken>> result = await api.fetchTokensByOwner(
      owner,
    );

    expect(result, isA<Failure<List<SolanaOwnedToken>>>());
    final DexFailure failure =
        (result as Failure<List<SolanaOwnedToken>>).failure;
    expect(failure.message, 'Invalid token holdings response payload.');
  });
}
