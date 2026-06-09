import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/asset_model.dart';
import 'package:dex/src/pages/assets/data/coingecko_ethereum_token_list_source.dart';
import 'package:dex/src/pages/assets/data/evm_dex_asset_repository.dart';
import 'package:dex/src/pages/assets/data/evm_token_catalog.dart';
import 'package:dex/src/pages/assets/data/evm_token_info_api.dart';
import 'package:dex/src/pages/assets/data/evm_tokens_by_owner_api.dart';

void main() {
  const String walletAddress = '0x1111111111111111111111111111111111111111';
  const String usdcContract = '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48';
  const String usdtContract = '0xdAC17F958D2ee523a2206206994597C13D831ec7';
  const String hskUsdtContract = '0xf1b50ed67a9e2cc94ad3c477779e2d4cbfff9029';
  const String hskUsdcContract = '0x054ed45810dbbab8b27668922d110669c9d88d0a';

  test(
    'EvmDexAssetRepository uses by-owner data when API returns holdings',
    () async {
      int nativeBalanceCalls = 0;
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: null,
            symbol: 'HSK',
            name: 'HashKey',
            decimals: 18,
            amount: Decimal.parse('1.25'),
            isNative: true,
          ),
          EvmOwnedToken(
            tokenAddress: hskUsdtContract,
            symbol: 'USDT',
            name: 'Tether USD',
            decimals: 6,
            amount: Decimal.parse('2.5'),
            isNative: false,
          ),
        ]),
        tokenInfoSource: const _FakeTokenInfoSource.unused(),
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{
          EvmTokenCatalog.hskWrappedNativeAddress.toLowerCase(): Decimal.parse(
            '0.16',
          ),
          hskUsdtContract.toLowerCase(): Decimal.parse('1.01'),
        }),
        nativeBalanceReader:
            ({
              required Web3Client client,
              required EthereumAddress owner,
            }) async {
              nativeBalanceCalls += 1;
              return BigInt.zero;
            },
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      expect(nativeBalanceCalls, 0);

      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets, hasLength(2));
      final DexAsset hsk = assets.firstWhere((DexAsset asset) {
        return asset.isNative;
      });
      final DexAsset usdt = assets.firstWhere((DexAsset asset) {
        return asset.contractAddress == hskUsdtContract;
      });
      expect(hsk.id, 'hsk');
      expect(hsk.balance, Decimal.parse('1.25'));
      expect(hsk.balanceBaseUnits, '1250000000000000000');
      expect(hsk.priceUsd, Decimal.parse('0.16'));
      expect(hsk.hasPrice, isTrue);
      expect(usdt.symbol, 'USDT');
      expect(usdt.name, 'Tether USD');
      expect(usdt.balanceBaseUnits, '2500000');
      expect(usdt.priceUsd, Decimal.parse('1.01'));
      expect(usdt.hasPrice, isTrue);
    },
  );

  test(
    'EvmDexAssetRepository prefers provider prices over market data',
    () async {
      final _FakeEvmMarketDataSource marketDataSource =
          _FakeEvmMarketDataSource(<String, Decimal>{
            hskUsdtContract.toLowerCase(): Decimal.parse('9.99'),
            hskUsdcContract.toLowerCase(): Decimal.parse('0.9998'),
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: hskUsdtContract,
            symbol: 'USDT',
            name: 'Tether USD',
            decimals: 6,
            amount: Decimal.parse('10'),
            isNative: false,
            tokenIcon: 'https://cdn.example.com/usdt.png',
            priceUsd: Decimal.parse('1.02'),
            source: 'hskswap',
          ),
          EvmOwnedToken(
            tokenAddress: hskUsdcContract,
            symbol: 'USDC',
            name: 'USD Coin',
            decimals: 6,
            amount: Decimal.parse('2.5'),
            isNative: false,
            tokenIcon: 'https://cdn.example.com/usdc.png',
          ),
        ]),
        tokenInfoSource: const _FakeTokenInfoSource.unused(),
        marketDataSource: marketDataSource,
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      final DexAsset usdt = assets.firstWhere((DexAsset asset) {
        return asset.contractAddress == hskUsdtContract;
      });
      final DexAsset usdc = assets.firstWhere((DexAsset asset) {
        return asset.contractAddress == hskUsdcContract;
      });
      expect(usdt.priceUsd, Decimal.parse('1.02'));
      expect(usdt.hasPrice, isTrue);
      expect(usdc.priceUsd, Decimal.parse('0.9998'));
      expect(usdc.hasPrice, isTrue);
      expect(marketDataSource.requests, <List<String>>[
        <String>[hskUsdcContract.toLowerCase()],
      ]);
    },
  );

  test('EvmDexAssetRepository derives provider price from valueUsd', () async {
    final _FakeEvmMarketDataSource marketDataSource = _FakeEvmMarketDataSource(
      <String, Decimal>{hskUsdtContract.toLowerCase(): Decimal.parse('9.99')},
    );
    final EvmDexAssetRepository repository = EvmDexAssetRepository(
      byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
        EvmOwnedToken(
          tokenAddress: hskUsdtContract,
          symbol: 'USDT',
          name: 'Tether USD',
          decimals: 6,
          amount: Decimal.parse('2'),
          isNative: false,
          tokenIcon: 'https://cdn.example.com/usdt.png',
          valueUsd: Decimal.parse('5'),
          source: 'hskswap',
        ),
      ]),
      tokenInfoSource: const _FakeTokenInfoSource.unused(),
      marketDataSource: marketDataSource,
    );

    final Result<List<DexAsset>> result = await repository.fetchAssets(
      chainKey: DexAssetChainKeys.hskMainnet,
      walletAddress: walletAddress,
    );

    expect(result, isA<Success<List<DexAsset>>>());
    final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
    expect(assets.single.priceUsd, Decimal.parse('2.5'));
    expect(assets.single.hasPrice, isTrue);
    expect(marketDataSource.requests, isEmpty);
  });

  test(
    'EvmDexAssetRepository enriches by-owner metadata from batch APIs',
    () async {
      final _FakeBatchEvmTokenInfoSource tokenInfoSource =
          _FakeBatchEvmTokenInfoSource(<String, EvmTokenInfo>{
            usdcContract.toLowerCase(): const EvmTokenInfo(
              tokenAddress: usdcContract,
              symbol: 'USDC',
              name: 'USD Coin',
              decimals: 6,
              tokenIcon: 'https://cdn.example.com/usdc.png',
            ),
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: usdcContract,
            symbol: usdcContract,
            name: usdcContract,
            decimals: 6,
            amount: Decimal.parse('0.75'),
            isNative: false,
          ),
        ]),
        tokenInfoSource: tokenInfoSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{
          usdcContract.toLowerCase(): Decimal.parse('0.9998'),
        }),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      expect(tokenInfoSource.requests, <String>[
        'batch|${DexAssetChainKeys.ethereumMainnet}',
      ]);
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.single.symbol, 'USDC');
      expect(assets.single.name, 'USD Coin');
      expect(assets.single.iconUrl, 'https://cdn.example.com/usdc.png');
      expect(assets.single.balanceBaseUnits, '750000');
      expect(assets.single.priceUsd, Decimal.parse('0.9998'));
    },
  );

  test(
    'EvmDexAssetRepository fills missing Ethereum icons from token list fallback',
    () async {
      final _FakeBatchEvmTokenInfoSource tokenInfoSource =
          _FakeBatchEvmTokenInfoSource(<String, EvmTokenInfo>{
            usdcContract.toLowerCase(): const EvmTokenInfo(
              tokenAddress: usdcContract,
              symbol: 'USDC',
              name: 'USD Coin',
              decimals: 6,
            ),
          });
      final _FakeTokenInfoFallbackSource fallbackSource =
          _FakeTokenInfoFallbackSource(<String, String>{
            'USDC': 'https://assets.example.com/usdc.png',
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: usdcContract,
            symbol: usdcContract,
            name: usdcContract,
            decimals: 6,
            amount: Decimal.parse('0.75'),
            isNative: false,
          ),
        ]),
        tokenInfoSource: tokenInfoSource,
        tokenIconFallbackSource: fallbackSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{
          usdcContract.toLowerCase(): Decimal.parse('0.9998'),
        }),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.single.symbol, 'USDC');
      expect(assets.single.name, 'USD Coin');
      expect(assets.single.decimals, 6);
      expect(assets.single.iconUrl, 'https://assets.example.com/usdc.png');
      expect(fallbackSource.requests, <String>[
        'ethereum-mainnet|${usdcContract.toLowerCase()}|USDC',
      ]);
    },
  );

  test(
    'EvmDexAssetRepository only fills icons when backend metadata is missing',
    () async {
      final _FakeTokenInfoFallbackSource fallbackSource =
          _FakeTokenInfoFallbackSource(<String, String>{
            'USDC': 'https://assets.example.com/usdc.png',
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: usdcContract,
            symbol: 'USDC',
            name: 'Mystery Token',
            decimals: 8,
            amount: Decimal.parse('0.75'),
            isNative: false,
          ),
        ]),
        tokenInfoSource: _FakeBatchEvmTokenInfoSource(
          const <String, EvmTokenInfo>{},
        ),
        tokenIconFallbackSource: fallbackSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{
          usdcContract.toLowerCase(): Decimal.parse('0.9998'),
        }),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.single.symbol, 'USDC');
      expect(assets.single.name, 'Mystery Token');
      expect(assets.single.decimals, 8);
      expect(assets.single.iconUrl, 'https://assets.example.com/usdc.png');
    },
  );

  test(
    'EvmDexAssetRepository keeps backend icon before token list fallback',
    () async {
      final _FakeBatchEvmTokenInfoSource tokenInfoSource =
          _FakeBatchEvmTokenInfoSource(<String, EvmTokenInfo>{
            usdcContract.toLowerCase(): const EvmTokenInfo(
              tokenAddress: usdcContract,
              symbol: 'USDC',
              name: 'USD Coin',
              decimals: 6,
              tokenIcon: 'https://backend.example.com/usdc.png',
            ),
          });
      final _FakeTokenInfoFallbackSource fallbackSource =
          _FakeTokenInfoFallbackSource(<String, String>{
            'USDC': 'https://assets.example.com/usdc.png',
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: usdcContract,
            symbol: usdcContract,
            name: usdcContract,
            decimals: 6,
            amount: Decimal.parse('0.75'),
            isNative: false,
          ),
        ]),
        tokenInfoSource: tokenInfoSource,
        tokenIconFallbackSource: fallbackSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{
          usdcContract.toLowerCase(): Decimal.parse('0.9998'),
        }),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.single.symbol, 'USDC');
      expect(assets.single.name, 'USD Coin');
      expect(assets.single.iconUrl, 'https://backend.example.com/usdc.png');
      expect(fallbackSource.requests, isEmpty);
    },
  );

  test('EvmDexAssetRepository fills HashKey token icons by symbol', () async {
    final _FakeTokenInfoFallbackSource fallbackSource =
        _FakeTokenInfoFallbackSource(<String, String>{
          'USDT': 'https://assets.example.com/usdt.png',
        });
    final EvmDexAssetRepository repository = EvmDexAssetRepository(
      byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
        EvmOwnedToken(
          tokenAddress: hskUsdtContract,
          symbol: 'USDT',
          name: 'Tether USD',
          decimals: 6,
          amount: Decimal.one,
          isNative: false,
        ),
      ]),
      tokenInfoSource: _FakeBatchEvmTokenInfoSource(
        const <String, EvmTokenInfo>{},
      ),
      tokenIconFallbackSource: fallbackSource,
      marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
    );

    final Result<List<DexAsset>> result = await repository.fetchAssets(
      chainKey: DexAssetChainKeys.hskMainnet,
      walletAddress: walletAddress,
    );

    expect(result, isA<Success<List<DexAsset>>>());
    final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
    expect(assets.single.symbol, 'USDT');
    expect(assets.single.contractAddress, hskUsdtContract);
    expect(assets.single.iconUrl, 'https://assets.example.com/usdt.png');
    expect(fallbackSource.requests, <String>[
      'hsk-mainnet|${hskUsdtContract.toLowerCase()}|USDT',
    ]);
  });

  test(
    'EvmDexAssetRepository tolerates empty token list icon fallback',
    () async {
      final _FakeTokenInfoFallbackSource fallbackSource =
          _FakeTokenInfoFallbackSource(<String, String>{});
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        byOwnerSource: _FakeEvmOwnedTokenSource.success(<EvmOwnedToken>[
          EvmOwnedToken(
            tokenAddress: hskUsdtContract,
            symbol: 'USDT',
            name: 'Tether USD',
            decimals: 6,
            amount: Decimal.one,
            isNative: false,
          ),
        ]),
        tokenInfoSource: _FakeBatchEvmTokenInfoSource(
          const <String, EvmTokenInfo>{},
        ),
        tokenIconFallbackSource: fallbackSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      expect(fallbackSource.requests, <String>[
        'hsk-mainnet|${hskUsdtContract.toLowerCase()}|USDT',
      ]);
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.single.iconUrl, isNull);
    },
  );

  test(
    'EvmDexAssetRepository falls back to catalog when by-owner API fails',
    () async {
      int nativeBalanceCalls = 0;
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        byOwnerSource: _FakeEvmOwnedTokenSource.failure('by-owner unavailable'),
        tokenInfoSource: _FakeEvmTokenInfoSource(
          const <String, EvmTokenInfo>{},
        ),
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
        nativeBalanceReader:
            ({
              required Web3Client client,
              required EthereumAddress owner,
            }) async {
              nativeBalanceCalls += 1;
              return BigInt.from(3000000000000000000);
            },
        erc20BalanceReader:
            ({
              required Web3Client client,
              required EthereumAddress owner,
              required EvmTokenDefinition token,
            }) async {
              return BigInt.zero;
            },
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      expect(nativeBalanceCalls, 1);
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets, hasLength(1));
      expect(assets.single.symbol, 'HSK');
      expect(assets.single.balance, Decimal.parse('3'));
      expect(assets.single.priceUsd, Decimal.zero);
      expect(assets.single.hasPrice, isFalse);
    },
  );

  test(
    'EvmDexAssetRepository falls back to catalog when by-owner API is empty',
    () async {
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        byOwnerSource: _FakeEvmOwnedTokenSource.success(
          const <EvmOwnedToken>[],
        ),
        tokenInfoSource: _FakeEvmTokenInfoSource(
          const <String, EvmTokenInfo>{},
        ),
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
        nativeBalanceReader:
            ({
              required Web3Client client,
              required EthereumAddress owner,
            }) async {
              return BigInt.from(900000000000000000);
            },
        erc20BalanceReader:
            ({
              required Web3Client client,
              required EthereumAddress owner,
              required EvmTokenDefinition token,
            }) async {
              return BigInt.zero;
            },
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: walletAddress,
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.first.symbol, 'HSK');
      expect(assets.first.balance, Decimal.parse('0.9'));
      expect(assets.first.priceUsd, Decimal.zero);
      expect(assets.first.hasPrice, isFalse);
    },
  );

  test(
    'EvmDexAssetRepository enriches ERC-20 icon from token-info API',
    () async {
      final _FakeEvmTokenInfoSource tokenInfoSource =
          _FakeEvmTokenInfoSource(<String, EvmTokenInfo>{
            usdcContract.toLowerCase(): const EvmTokenInfo(
              tokenAddress: usdcContract,
              symbol: 'USDC',
              name: 'USD Coin',
              decimals: 6,
              tokenIcon: 'https://cdn.example.com/usdc.png',
            ),
            usdtContract.toLowerCase(): const EvmTokenInfo(
              tokenAddress: usdtContract,
              symbol: 'USDT',
              name: 'Tether USD',
              decimals: 6,
            ),
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        tokenInfoSource: tokenInfoSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.ethereumMainnet,
        walletAddress: '',
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;

      expect(assets, hasLength(3));
      final DexAsset usdc = assets.firstWhere((DexAsset item) {
        return item.id == 'usdc';
      });
      final DexAsset usdt = assets.firstWhere((DexAsset item) {
        return item.id == 'usdt';
      });
      expect(usdc.iconUrl, 'https://cdn.example.com/usdc.png');
      expect(usdt.iconUrl, isNull);

      expect(tokenInfoSource.requests, hasLength(2));
      expect(
        tokenInfoSource.requests,
        contains('ethereum-mainnet|${usdcContract.toLowerCase()}'),
      );
      expect(
        tokenInfoSource.requests,
        contains('ethereum-mainnet|${usdtContract.toLowerCase()}'),
      );
    },
  );

  test(
    'EvmDexAssetRepository only keeps HSK in HashKey catalog fallback',
    () async {
      final _FakeEvmTokenInfoSource tokenInfoSource = _FakeEvmTokenInfoSource(
        const <String, EvmTokenInfo>{},
      );
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        tokenInfoSource: tokenInfoSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: '',
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets.map((DexAsset asset) => asset.symbol), <String>['HSK']);
      expect(tokenInfoSource.requests, <String>[
        'hsk-mainnet|${EvmTokenCatalog.hskWrappedNativeAddress.toLowerCase()}',
      ]);
    },
  );

  test(
    'EvmDexAssetRepository queries WHSK metadata for native HSK fallback',
    () async {
      final String wrappedHsk = EvmTokenCatalog.hskWrappedNativeAddress
          .toLowerCase();
      final _FakeBatchEvmTokenInfoSource tokenInfoSource =
          _FakeBatchEvmTokenInfoSource(<String, EvmTokenInfo>{
            wrappedHsk: EvmTokenInfo(
              tokenAddress: wrappedHsk,
              symbol: 'WHSK',
              name: 'Wrapped HSK',
              decimals: 18,
            ),
          });
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        tokenInfoSource: tokenInfoSource,
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{}),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: '',
      );

      expect(result, isA<Success<List<DexAsset>>>());
      expect(tokenInfoSource.batchRequests, <List<String>>[
        <String>[wrappedHsk],
      ]);

      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets, hasLength(1));
      expect(assets.single.symbol, 'HSK');
      expect(assets.single.name, 'HashKey');
      expect(assets.single.contractAddress, isNull);
      expect(assets.single.isNative, isTrue);
    },
  );

  test(
    'EvmDexAssetRepository applies wrapped HSK price to native fallback',
    () async {
      final EvmDexAssetRepository repository = EvmDexAssetRepository(
        enableCoinGeckoTokenListFallback: false,
        tokenInfoSource: const _FakeTokenInfoSource.unused(),
        marketDataSource: _FakeEvmMarketDataSource(<String, Decimal>{
          EvmTokenCatalog.hskWrappedNativeAddress.toLowerCase(): Decimal.parse(
            '0.16',
          ),
        }),
      );

      final Result<List<DexAsset>> result = await repository.fetchAssets(
        chainKey: DexAssetChainKeys.hskMainnet,
        walletAddress: '',
      );

      expect(result, isA<Success<List<DexAsset>>>());
      final List<DexAsset> assets = (result as Success<List<DexAsset>>).value;
      expect(assets, hasLength(1));
      expect(assets.single.symbol, 'HSK');
      expect(assets.single.priceUsd, Decimal.parse('0.16'));
      expect(assets.single.hasPrice, isTrue);
    },
  );
}

final class _FakeEvmOwnedTokenSource implements EvmOwnedTokenSource {
  _FakeEvmOwnedTokenSource.success(List<EvmOwnedToken> tokens)
    : _result = Success<List<EvmOwnedToken>>(tokens);

  _FakeEvmOwnedTokenSource.failure(String message)
    : _result = Failure<List<EvmOwnedToken>>(DexFailure(message));

  final Result<List<EvmOwnedToken>> _result;

  @override
  Future<Result<List<EvmOwnedToken>>> fetchTokensByOwner({
    required String chainKey,
    required String owner,
  }) async {
    return _result;
  }
}

final class _FakeEvmTokenInfoSource implements EvmTokenInfoSource {
  _FakeEvmTokenInfoSource(this._infosByAddress);

  final Map<String, EvmTokenInfo> _infosByAddress;
  final List<String> requests = <String>[];

  @override
  Future<Result<EvmTokenInfo>> fetchTokenInfo({
    required String chainKey,
    required String tokenAddress,
  }) async {
    final String normalizedAddress = tokenAddress.trim().toLowerCase();
    requests.add('$chainKey|$normalizedAddress');
    final EvmTokenInfo? info = _infosByAddress[normalizedAddress];
    if (info == null) {
      return const Failure<EvmTokenInfo>(DexFailure('token info unavailable'));
    }
    return Success<EvmTokenInfo>(info);
  }
}

final class _FakeBatchEvmTokenInfoSource
    implements EvmTokenInfoSource, EvmTokenInfoBatchSource {
  _FakeBatchEvmTokenInfoSource(this._infosByAddress);

  final Map<String, EvmTokenInfo> _infosByAddress;
  final List<String> requests = <String>[];
  final List<List<String>> batchRequests = <List<String>>[];

  @override
  Future<Result<EvmTokenInfo>> fetchTokenInfo({
    required String chainKey,
    required String tokenAddress,
  }) async {
    requests.add('single|$chainKey|${tokenAddress.toLowerCase()}');
    final EvmTokenInfo? info = _infosByAddress[tokenAddress.toLowerCase()];
    if (info == null) {
      return const Failure<EvmTokenInfo>(DexFailure('token info unavailable'));
    }
    return Success<EvmTokenInfo>(info);
  }

  @override
  Future<Result<Map<String, EvmTokenInfo>>> fetchTokenInfos({
    required String chainKey,
    required List<String> tokenAddresses,
  }) async {
    requests.add('batch|$chainKey');
    batchRequests.add(
      tokenAddresses
          .map((String tokenAddress) => tokenAddress.toLowerCase())
          .toList(growable: false),
    );
    final Map<String, EvmTokenInfo> infosByAddress = <String, EvmTokenInfo>{};
    for (final String tokenAddress in tokenAddresses) {
      final EvmTokenInfo? info = _infosByAddress[tokenAddress.toLowerCase()];
      if (info != null) {
        infosByAddress[tokenAddress.toLowerCase()] = info;
      }
    }
    return Success<Map<String, EvmTokenInfo>>(infosByAddress);
  }
}

final class _FakeTokenInfoSource implements EvmTokenInfoSource {
  const _FakeTokenInfoSource.unused();

  @override
  Future<Result<EvmTokenInfo>> fetchTokenInfo({
    required String chainKey,
    required String tokenAddress,
  }) async {
    return const Failure<EvmTokenInfo>(DexFailure('unused'));
  }
}

final class _FakeTokenInfoFallbackSource implements EvmTokenIconFallbackSource {
  _FakeTokenInfoFallbackSource(this._infosByAddress);

  final Map<String, String> _infosByAddress;
  final List<String> requests = <String>[];

  @override
  Future<Result<Map<String, String>>> fetchTokenIcons({
    required String chainKey,
    required List<EvmTokenIconFallbackRequest> tokens,
  }) async {
    final Map<String, String> iconsByAddress = <String, String>{};
    for (final EvmTokenIconFallbackRequest token in tokens) {
      final String normalizedAddress = token.tokenAddress.trim().toLowerCase();
      final String normalizedSymbol = token.symbol.trim().toUpperCase();
      requests.add('$chainKey|$normalizedAddress|$normalizedSymbol');
      final String? iconUrl = _infosByAddress[normalizedSymbol];
      if (iconUrl != null) {
        iconsByAddress[normalizedAddress] = iconUrl;
      }
    }
    return Success<Map<String, String>>(iconsByAddress);
  }
}

final class _FakeEvmMarketDataSource implements EvmMarketDataSource {
  _FakeEvmMarketDataSource(this._pricesByAddress);

  final Map<String, Decimal> _pricesByAddress;
  final List<List<String>> requests = <List<String>>[];

  @override
  Future<Result<Map<String, Decimal>>> fetchPrices({
    required String chainKey,
    required List<String> tokenAddresses,
  }) async {
    requests.add(
      tokenAddresses
          .map((String tokenAddress) => tokenAddress.toLowerCase())
          .toList(growable: false),
    );
    return Success<Map<String, Decimal>>(_pricesByAddress);
  }
}
