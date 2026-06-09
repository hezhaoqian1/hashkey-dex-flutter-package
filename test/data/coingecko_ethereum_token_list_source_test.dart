import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/coingecko_ethereum_token_list_source.dart';

void main() {
  const String usdc = '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48';
  const String requestedToken = '0x3333333333333333333333333333333333333333';

  test(
    'CoinGeckoEthereumTokenListSource maps matching Ethereum token symbols',
    () async {
      int requests = 0;
      final CoinGeckoEthereumTokenListSource source =
          CoinGeckoEthereumTokenListSource(
            get: (Uri uri, {Map<String, String>? headers}) async {
              requests += 1;
              expect(
                uri.toString(),
                'https://tokens.coingecko.com/ethereum/all.json',
              );
              expect(headers?['accept'], 'application/json');
              return http.Response(_tokenListJson(usdc), 200);
            },
          );

      final Result<Map<String, String>> result = await source.fetchTokenIcons(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        tokens: const <EvmTokenIconFallbackRequest>[
          EvmTokenIconFallbackRequest(
            tokenAddress: requestedToken,
            symbol: 'usdc',
          ),
        ],
      );

      expect(result, isA<Success<Map<String, String>>>());
      final Map<String, String> icons =
          (result as Success<Map<String, String>>).value;
      expect(requests, 1);
      expect(
        icons[requestedToken.toLowerCase()],
        'https://assets.example.com/usdc.png',
      );
    },
  );

  test('CoinGeckoEthereumTokenListSource skips unknown symbols', () async {
    final CoinGeckoEthereumTokenListSource source =
        CoinGeckoEthereumTokenListSource(
          get: (Uri uri, {Map<String, String>? headers}) async {
            return http.Response(_tokenListJson(usdc), 200);
          },
        );

    final Result<Map<String, String>> result = await source.fetchTokenIcons(
      chainKey: DexAssetChainKeys.ethereumMainnet,
      tokens: const <EvmTokenIconFallbackRequest>[
        EvmTokenIconFallbackRequest(
          tokenAddress: requestedToken,
          symbol: 'UNKNOWN',
        ),
      ],
    );

    expect(result, isA<Success<Map<String, String>>>());
    expect((result as Success<Map<String, String>>).value, isEmpty);
  });

  test(
    'CoinGeckoEthereumTokenListSource supports HashKey Chain symbols',
    () async {
      int requests = 0;
      final CoinGeckoEthereumTokenListSource source =
          CoinGeckoEthereumTokenListSource(
            get: (Uri uri, {Map<String, String>? headers}) async {
              requests += 1;
              return http.Response(_tokenListJson(usdc), 200);
            },
          );

      final Result<Map<String, String>> result = await source.fetchTokenIcons(
        chainKey: DexAssetChainKeys.hskMainnet,
        tokens: const <EvmTokenIconFallbackRequest>[
          EvmTokenIconFallbackRequest(
            tokenAddress: requestedToken,
            symbol: 'USDC',
          ),
        ],
      );

      expect(result, isA<Success<Map<String, String>>>());
      final Map<String, String> icons =
          (result as Success<Map<String, String>>).value;
      expect(
        icons[requestedToken.toLowerCase()],
        'https://assets.example.com/usdc.png',
      );
      expect(requests, 1);
    },
  );

  test('CoinGeckoEthereumTokenListSource skips unsupported chains', () async {
    int requests = 0;
    final CoinGeckoEthereumTokenListSource source =
        CoinGeckoEthereumTokenListSource(
          get: (Uri uri, {Map<String, String>? headers}) async {
            requests += 1;
            return http.Response(_tokenListJson(usdc), 200);
          },
        );

    final Result<Map<String, String>> result = await source.fetchTokenIcons(
      chainKey: DexAssetChainKeys.solanaMainnet,
      tokens: const <EvmTokenIconFallbackRequest>[
        EvmTokenIconFallbackRequest(
          tokenAddress: requestedToken,
          symbol: 'USDC',
        ),
      ],
    );

    expect(result, isA<Success<Map<String, String>>>());
    expect((result as Success<Map<String, String>>).value, isEmpty);
    expect(requests, 0);
  });

  test('CoinGeckoEthereumTokenListSource reuses in-memory cache', () async {
    int requests = 0;
    DateTime now = DateTime(2026);
    final CoinGeckoEthereumTokenListSource source =
        CoinGeckoEthereumTokenListSource(
          now: () => now,
          get: (Uri uri, {Map<String, String>? headers}) async {
            requests += 1;
            return http.Response(_tokenListJson(usdc), 200);
          },
        );

    await source.fetchTokenIcons(
      chainKey: DexAssetChainKeys.ethereumMainnet,
      tokens: const <EvmTokenIconFallbackRequest>[
        EvmTokenIconFallbackRequest(
          tokenAddress: requestedToken,
          symbol: 'USDC',
        ),
      ],
    );
    now = now.add(const Duration(hours: 1));
    await source.fetchTokenIcons(
      chainKey: DexAssetChainKeys.ethereumMainnet,
      tokens: const <EvmTokenIconFallbackRequest>[
        EvmTokenIconFallbackRequest(
          tokenAddress: requestedToken,
          symbol: 'USDC',
        ),
      ],
    );

    expect(requests, 1);
  });

  test(
    'CoinGeckoEthereumTokenListSource fails closed on invalid payload',
    () async {
      final CoinGeckoEthereumTokenListSource source =
          CoinGeckoEthereumTokenListSource(
            get: (Uri uri, {Map<String, String>? headers}) async {
              return http.Response('not-json', 200);
            },
          );

      final Result<Map<String, String>> result = await source.fetchTokenIcons(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        tokens: const <EvmTokenIconFallbackRequest>[
          EvmTokenIconFallbackRequest(
            tokenAddress: requestedToken,
            symbol: 'USDC',
          ),
        ],
      );

      expect(result, isA<Success<Map<String, String>>>());
      expect((result as Success<Map<String, String>>).value, isEmpty);
    },
  );
}

String _tokenListJson(String usdc) {
  return '''
{
  "name": "CoinGecko",
  "tokens": [
    {
      "chainId": 1,
      "address": "$usdc",
      "name": "USD Coin",
      "symbol": "USDC",
      "decimals": 6,
      "logoURI": "https://assets.example.com/usdc.png"
    },
    {
      "chainId": 43114,
      "address": "0x1111111111111111111111111111111111111111",
      "name": "Wrong Chain",
      "symbol": "WRONG",
      "decimals": 18,
      "logoURI": "https://assets.example.com/wrong.png"
    },
    {
      "chainId": 1,
      "address": "0x2222222222222222222222222222222222222222",
      "name": "Insecure Icon",
      "symbol": "BAD",
      "decimals": 18,
      "logoURI": "http://assets.example.com/bad.png"
    }
  ]
}
''';
}
