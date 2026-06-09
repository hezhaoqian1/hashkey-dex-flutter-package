import 'package:decimal/decimal.dart';
import 'package:http/http.dart' as http;
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import '../../../core/amount/amount_units.dart';
import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/logging/dex_logger.dart';
import '../../../core/result.dart';
import 'asset_model.dart';
import 'asset_repository.dart';
import 'coingecko_ethereum_token_list_source.dart';
import 'evm_token_catalog.dart';
import 'evm_token_info_api.dart';
import 'evm_tokens_by_owner_api.dart';

const String _erc20BalanceOfAbi = '''
[
  {
    "constant": true,
    "inputs": [{"name": "owner", "type": "address"}],
    "name": "balanceOf",
    "outputs": [{"name": "", "type": "uint256"}],
    "stateMutability": "view",
    "type": "function"
  }
]
''';

typedef EvmNativeBalanceReader =
    Future<BigInt> Function({
      required Web3Client client,
      required EthereumAddress owner,
    });

typedef EvmErc20BalanceReader =
    Future<BigInt> Function({
      required EvmTokenDefinition token,
      required EthereumAddress owner,
      required Web3Client client,
    });

/// Loads native and ERC-20 balances for EVM chains.
final class EvmDexAssetRepository
    implements DexAssetRepository, DisposableDexAssetRepository {
  EvmDexAssetRepository({
    Web3Client Function(EvmChainConfig chain)? clientFactory,
    EvmOwnedTokenSource? byOwnerSource,
    EvmTokenInfoSource? tokenInfoSource,
    EvmTokenIconFallbackSource? tokenIconFallbackSource,
    EvmMarketDataSource? marketDataSource,
    EvmNativeBalanceReader? nativeBalanceReader,
    EvmErc20BalanceReader? erc20BalanceReader,
    bool enableCoinGeckoTokenListFallback =
        defaultEnableCoinGeckoTokenListFallback,
  }) : _clientFactory = clientFactory ?? _defaultClientFactory,
       _byOwnerSource = byOwnerSource ?? EvmTokensByOwnerApi(),
       _tokenInfoSource = tokenInfoSource ?? EvmTokenInfoApi(),
       _tokenIconFallbackSource = enableCoinGeckoTokenListFallback
           ? tokenIconFallbackSource ?? CoinGeckoEthereumTokenListSource()
           : null,
       _marketDataSource = marketDataSource ?? EvmTokenInfoApi(),
       _nativeBalanceReader =
           nativeBalanceReader ?? _readNativeBalanceBaseUnits,
       _erc20BalanceReader = erc20BalanceReader ?? _readErc20BalanceBaseUnits;

  final Web3Client Function(EvmChainConfig chain) _clientFactory;
  final EvmOwnedTokenSource _byOwnerSource;
  final EvmTokenInfoSource _tokenInfoSource;
  final EvmTokenIconFallbackSource? _tokenIconFallbackSource;
  final EvmMarketDataSource _marketDataSource;
  final EvmNativeBalanceReader _nativeBalanceReader;
  final EvmErc20BalanceReader _erc20BalanceReader;
  final Map<String, Web3Client> _clients = <String, Web3Client>{};
  final Map<String, EvmTokenInfo> _tokenInfoCache = <String, EvmTokenInfo>{};

  @override
  Future<void> dispose() async {
    final List<Web3Client> clients = _clients.values.toList(growable: false);
    _clients.clear();
    _tokenInfoCache.clear();
    for (final Web3Client client in clients) {
      try {
        await client.dispose();
      } catch (error, stackTrace) {
        DexLogger.logger(
          'evm_asset_repository',
        ).warning('Failed to dispose Web3 client.', error, stackTrace);
      }
    }
  }

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    final EvmChainConfig chain = EvmChainRegistry.resolve(chainKey);
    final String address = walletAddress?.trim() ?? '';

    if (address.isEmpty || !EvmAccount.isValidAddress(address)) {
      final List<EvmTokenDefinition> catalog = await _enrichCatalog(
        EvmTokenCatalog.forChain(chain),
        chain: chain,
      );
      return Success<List<DexAsset>>(
        catalog
            .map((EvmTokenDefinition token) {
              return _toAsset(
                token,
                chain: chain,
                balance: Decimal.zero,
                balanceBaseUnits: '0',
              );
            })
            .toList(growable: false),
      );
    }

    final Result<List<EvmOwnedToken>> byOwnerResult = await _byOwnerSource
        .fetchTokensByOwner(chainKey: chain.key, owner: address);
    if (byOwnerResult case Success<List<EvmOwnedToken>>(
      :final List<EvmOwnedToken> value,
    )) {
      if (value.isNotEmpty) {
        final List<DexAsset> byOwnerAssets = await _buildByOwnerAssets(
          value,
          chain: chain,
        );
        return Success<List<DexAsset>>(byOwnerAssets);
      }
      DexLogger.logger(
        'evm_asset_repository',
      ).info('No holdings returned by by-owner API. Falling back to RPC.');
    } else if (byOwnerResult case Failure<List<EvmOwnedToken>>(
      :final DexFailure failure,
    )) {
      DexLogger.logger('evm_asset_repository').warning(
        'by-owner API failed. Falling back to RPC.',
        failure.error,
        failure.stackTrace,
      );
    }

    final List<EvmTokenDefinition> catalog = await _enrichCatalog(
      EvmTokenCatalog.forChain(chain),
      chain: chain,
    );
    final Web3Client client = _clientFor(chain);
    final EthereumAddress owner = EthereumAddress.fromHex(address);

    final List<Future<DexAsset>> jobs = catalog
        .map((EvmTokenDefinition token) {
          return _fetchTokenAsset(
            token,
            chain: chain,
            owner: owner,
            client: client,
          );
        })
        .toList(growable: false);

    final List<DexAsset> assets = await Future.wait(jobs);
    return Success<List<DexAsset>>(assets);
  }

  Future<List<DexAsset>> _buildByOwnerAssets(
    List<EvmOwnedToken> tokens, {
    required EvmChainConfig chain,
  }) async {
    final List<EvmOwnedToken> enrichedTokens = await _enrichOwnedTokens(
      tokens,
      chain: chain,
    );
    final Map<String, Decimal> priceMap = await _loadOwnedTokenPriceMap(
      enrichedTokens,
      chain: chain,
    );
    return enrichedTokens
        .map((EvmOwnedToken token) {
          return _ownedTokenToAsset(token, chain: chain, priceMap: priceMap);
        })
        .toList(growable: false);
  }

  Future<List<EvmOwnedToken>> _enrichOwnedTokens(
    List<EvmOwnedToken> tokens, {
    required EvmChainConfig chain,
  }) async {
    final List<EvmOwnedToken> seededTokens = tokens
        .map((EvmOwnedToken token) => _seedOwnedTokenMetadata(token, chain))
        .toList(growable: false);
    final List<String> tokenAddresses = _ownedTokenAddressesNeedingInfo(
      seededTokens,
      chain: chain,
    );
    if (tokenAddresses.isEmpty) {
      return seededTokens;
    }

    final Map<String, EvmTokenInfo> infosByAddress = await _loadTokenInfos(
      tokenAddresses,
      chain: chain,
      fallbackSymbolsByAddress: _ownedTokenSymbolsByAddress(seededTokens),
    );
    return seededTokens
        .map((EvmOwnedToken token) {
          final String? tokenAddress = token.tokenAddress?.trim();
          final EvmTokenInfo? info = tokenAddress == null
              ? null
              : infosByAddress[tokenAddress.toLowerCase()];
          return _mergeOwnedTokenInfo(token, info);
        })
        .toList(growable: false);
  }

  Map<String, String> _ownedTokenSymbolsByAddress(List<EvmOwnedToken> tokens) {
    final Map<String, String> symbolsByAddress = <String, String>{};
    for (final EvmOwnedToken token in tokens) {
      final String? tokenAddress = token.tokenAddress?.trim().toLowerCase();
      if (tokenAddress == null || tokenAddress.isEmpty) {
        continue;
      }
      symbolsByAddress[tokenAddress] = token.symbol.trim();
    }
    return Map<String, String>.unmodifiable(symbolsByAddress);
  }

  EvmOwnedToken _seedOwnedTokenMetadata(
    EvmOwnedToken token,
    EvmChainConfig chain,
  ) {
    final EvmTokenDefinition? local = _resolveLocalDefinition(token, chain);
    if (local == null) {
      return token;
    }
    return _applyDefinitionToOwnedToken(token, local);
  }

  List<String> _ownedTokenAddressesNeedingInfo(
    List<EvmOwnedToken> tokens, {
    required EvmChainConfig chain,
  }) {
    final EvmChainConfig targetChain = chain;
    final Set<String> seen = <String>{};
    final List<String> addresses = <String>[];
    for (final EvmOwnedToken token in tokens) {
      if (!_shouldResolveOwnedTokenInfo(token, chain: targetChain)) {
        continue;
      }
      final String? tokenAddress = token.tokenAddress?.trim();
      if (tokenAddress == null || tokenAddress.isEmpty) {
        continue;
      }
      if (seen.add(tokenAddress.toLowerCase())) {
        addresses.add(tokenAddress);
      }
    }
    return List<String>.unmodifiable(addresses);
  }

  Future<Map<String, EvmTokenInfo>> _loadTokenInfos(
    List<String> tokenAddresses, {
    required EvmChainConfig chain,
    required Map<String, String> fallbackSymbolsByAddress,
  }) async {
    final Result<Map<String, EvmTokenInfo>> batchResult =
        switch (_tokenInfoSource) {
          EvmTokenInfoBatchSource batchSource =>
            await batchSource.fetchTokenInfos(
              chainKey: chain.key,
              tokenAddresses: tokenAddresses,
            ),
          _ => const Failure<Map<String, EvmTokenInfo>>(
            DexFailure('Batch token info not supported.'),
          ),
        };

    if (batchResult case Success<Map<String, EvmTokenInfo>>(
      :final Map<String, EvmTokenInfo> value,
    )) {
      final Map<String, EvmTokenInfo> normalizedInfos = _normalizeInfoMap(
        value,
      );
      final Map<String, EvmTokenInfo> enrichedInfos =
          await _mergeTokenInfoFallbacks(
            tokenAddresses,
            chain: chain,
            primaryInfos: normalizedInfos,
            fallbackSymbolsByAddress: fallbackSymbolsByAddress,
          );
      for (final MapEntry<String, EvmTokenInfo> entry
          in enrichedInfos.entries) {
        _tokenInfoCache[_cacheKey(chain: chain, tokenAddress: entry.key)] =
            entry.value;
      }
      return enrichedInfos;
    }

    if (batchResult case Failure<Map<String, EvmTokenInfo>>(
      :final DexFailure failure,
    )) {
      DexLogger.logger('evm_asset_repository').warning(
        'Failed to enrich EVM token metadata in batch. Falling back to single requests.',
        failure.error,
        failure.stackTrace,
      );
    }

    final List<(String, Result<EvmTokenInfo>)> pairs = await Future.wait(
      tokenAddresses.map((String tokenAddress) async {
        final Result<EvmTokenInfo> result = await _fetchTokenInfo(
          chain: chain,
          tokenAddress: tokenAddress,
        );
        return (tokenAddress, result);
      }),
    );

    final Map<String, EvmTokenInfo> infosByAddress = <String, EvmTokenInfo>{};
    for (final (String tokenAddress, Result<EvmTokenInfo> result) in pairs) {
      switch (result) {
        case Success<EvmTokenInfo>(:final EvmTokenInfo value):
          infosByAddress[tokenAddress.toLowerCase()] = value;
        case Failure<EvmTokenInfo>(:final DexFailure failure):
          DexLogger.logger('evm_asset_repository').warning(
            'Failed to enrich metadata for $tokenAddress on ${chain.key}.',
            failure.error,
            failure.stackTrace,
          );
      }
    }
    return _mergeTokenInfoFallbacks(
      tokenAddresses,
      chain: chain,
      primaryInfos: infosByAddress,
      fallbackSymbolsByAddress: fallbackSymbolsByAddress,
    );
  }

  Future<Map<String, EvmTokenInfo>> _mergeTokenIconFallbacks(
    List<String> tokenAddresses, {
    required EvmChainConfig chain,
    required Map<String, EvmTokenInfo> primaryInfos,
    required Map<String, String> fallbackSymbolsByAddress,
  }) async {
    final EvmTokenIconFallbackSource? fallbackSource = _tokenIconFallbackSource;
    if (fallbackSource == null) {
      return primaryInfos;
    }

    final List<EvmTokenIconFallbackRequest> fallbackRequests = tokenAddresses
        .where((String tokenAddress) {
          final String normalizedAddress = tokenAddress.trim().toLowerCase();
          if (normalizedAddress.isEmpty) {
            return false;
          }
          return _needsTokenInfoFallback(
            primaryInfos[normalizedAddress],
            tokenAddress: normalizedAddress,
          );
        })
        .map((String tokenAddress) {
          final String normalizedAddress = tokenAddress.trim().toLowerCase();
          final EvmTokenInfo? info = primaryInfos[normalizedAddress];
          final String fallbackSymbol =
              info?.symbol.trim() ??
              fallbackSymbolsByAddress[normalizedAddress]?.trim() ??
              '';
          return EvmTokenIconFallbackRequest(
            tokenAddress: normalizedAddress,
            symbol: fallbackSymbol,
          );
        })
        .where((EvmTokenIconFallbackRequest request) {
          return _isUsableText(
            request.symbol,
            contractAddress: request.tokenAddress,
          );
        })
        .toList(growable: false);
    if (fallbackRequests.isEmpty) {
      return primaryInfos;
    }

    final Result<Map<String, String>> fallbackResult = await fallbackSource
        .fetchTokenIcons(chainKey: chain.key, tokens: fallbackRequests);
    if (fallbackResult case Failure<Map<String, String>>(
      :final DexFailure failure,
    )) {
      DexLogger.logger('evm_asset_repository').warning(
        'Failed to load token icon fallback for ${chain.key}.',
        failure.error,
        failure.stackTrace,
      );
      return primaryInfos;
    }
    final Map<String, String> fallbackIcons =
        switch (fallbackResult) {
          Success<Map<String, String>>(:final Map<String, String> value) =>
            value,
          _ => const <String, String>{},
        }.map((String address, String iconUrl) {
          return MapEntry<String, String>(
            address.trim().toLowerCase(),
            iconUrl,
          );
        });

    if (fallbackIcons.isEmpty) {
      return primaryInfos;
    }

    final Map<String, EvmTokenInfo> mergedInfos = <String, EvmTokenInfo>{
      ...primaryInfos,
    };
    for (final EvmTokenIconFallbackRequest request in fallbackRequests) {
      final String normalizedAddress = request.tokenAddress
          .trim()
          .toLowerCase();
      final String? iconUrl = fallbackIcons[normalizedAddress];
      if (iconUrl == null) {
        continue;
      }
      final EvmTokenInfo? primaryInfo = mergedInfos[normalizedAddress];
      mergedInfos[normalizedAddress] = primaryInfo == null
          ? _fallbackIconInfo(tokenAddress: normalizedAddress, iconUrl: iconUrl)
          : _mergeTokenIconFallback(primaryInfo, iconUrl);
    }
    return Map<String, EvmTokenInfo>.unmodifiable(mergedInfos);
  }

  Future<Map<String, EvmTokenInfo>> _mergeTokenInfoFallbacks(
    List<String> tokenAddresses, {
    required EvmChainConfig chain,
    required Map<String, EvmTokenInfo> primaryInfos,
    required Map<String, String> fallbackSymbolsByAddress,
  }) {
    return _mergeTokenIconFallbacks(
      tokenAddresses,
      chain: chain,
      primaryInfos: primaryInfos,
      fallbackSymbolsByAddress: fallbackSymbolsByAddress,
    );
  }

  bool _needsTokenInfoFallback(
    EvmTokenInfo? info, {
    required String tokenAddress,
  }) {
    if (info == null) {
      return true;
    }
    final String? iconUrl = _normalizeIconUrl(info.tokenIcon);
    return iconUrl == null;
  }

  EvmTokenInfo _fallbackIconInfo({
    required String tokenAddress,
    required String iconUrl,
  }) {
    return EvmTokenInfo(
      tokenAddress: tokenAddress,
      symbol: tokenAddress,
      name: tokenAddress,
      decimals: 0,
      tokenIcon: _normalizeIconUrl(iconUrl),
    );
  }

  EvmTokenInfo _mergeTokenIconFallback(EvmTokenInfo primary, String iconUrl) {
    return EvmTokenInfo(
      tokenAddress: primary.tokenAddress,
      symbol: primary.symbol,
      name: primary.name,
      decimals: primary.decimals,
      oracleAddress: primary.oracleAddress,
      tokenIcon: _resolveIconUrl(current: primary.tokenIcon, fallback: iconUrl),
    );
  }

  Future<Result<EvmTokenInfo>> _fetchTokenInfo({
    required EvmChainConfig chain,
    required String tokenAddress,
  }) async {
    final String cacheKey = _cacheKey(chain: chain, tokenAddress: tokenAddress);
    final EvmTokenInfo? cached = _tokenInfoCache[cacheKey];
    if (cached != null) {
      return Success<EvmTokenInfo>(cached);
    }

    final Result<EvmTokenInfo> result = await _tokenInfoSource.fetchTokenInfo(
      chainKey: chain.key,
      tokenAddress: tokenAddress,
    );
    if (result case Success<EvmTokenInfo>(:final EvmTokenInfo value)) {
      _tokenInfoCache[cacheKey] = value;
    }
    return result;
  }

  EvmOwnedToken _mergeOwnedTokenInfo(EvmOwnedToken token, EvmTokenInfo? info) {
    final String? tokenAddress = token.tokenAddress?.trim();
    if (tokenAddress == null || tokenAddress.isEmpty || info == null) {
      return token;
    }

    final String symbol = _resolveSymbol(
      current: token.symbol,
      fallback: info.symbol,
      contractAddress: tokenAddress,
    );
    final String name = _resolveName(
      current: token.name,
      fallback: info.name,
      symbol: symbol,
      contractAddress: tokenAddress,
    );
    final int decimals = token.decimals > 0 ? token.decimals : info.decimals;
    return token.copyWith(
      symbol: symbol,
      name: name,
      decimals: decimals,
      tokenIcon: _resolveIconUrl(
        current: token.tokenIcon,
        fallback: info.tokenIcon,
      ),
    );
  }

  EvmOwnedToken _applyDefinitionToOwnedToken(
    EvmOwnedToken token,
    EvmTokenDefinition definition,
  ) {
    final String? tokenAddress = token.tokenAddress?.trim();
    final String symbol = _resolveSymbol(
      current: token.symbol,
      fallback: definition.symbol,
      contractAddress: tokenAddress,
    );
    final String name = _resolveName(
      current: token.name,
      fallback: definition.name,
      symbol: symbol,
      contractAddress: tokenAddress,
    );
    final int decimals = token.decimals > 0
        ? token.decimals
        : definition.decimals;
    return token.copyWith(
      symbol: symbol,
      name: name,
      decimals: decimals,
      tokenIcon: _resolveIconUrl(
        current: token.tokenIcon,
        fallback: definition.iconUrl,
      ),
    );
  }

  EvmTokenDefinition? _resolveLocalDefinition(
    EvmOwnedToken token,
    EvmChainConfig chain,
  ) {
    final List<EvmTokenDefinition> catalog = EvmTokenCatalog.forChain(chain);
    if (_isOwnedNativeToken(token, chain: chain)) {
      for (final EvmTokenDefinition definition in catalog) {
        if (definition.isNative) {
          return definition;
        }
      }
    }

    final String? tokenAddress = token.tokenAddress?.trim().toLowerCase();
    if (tokenAddress == null || tokenAddress.isEmpty) {
      return null;
    }
    for (final EvmTokenDefinition definition in catalog) {
      final String? contractAddress = definition.contractAddress
          ?.trim()
          .toLowerCase();
      if (contractAddress == tokenAddress) {
        return definition;
      }
    }
    return null;
  }

  bool _shouldResolveOwnedTokenInfo(
    EvmOwnedToken token, {
    required EvmChainConfig chain,
  }) {
    if (_isOwnedNativeToken(token, chain: chain)) {
      return false;
    }
    final String? tokenAddress = token.tokenAddress?.trim();
    if (tokenAddress == null || tokenAddress.isEmpty) {
      return false;
    }
    final String iconUrl = token.tokenIcon?.trim() ?? '';
    if (iconUrl.isEmpty) {
      return true;
    }
    return !_isUsableText(token.symbol.trim(), contractAddress: tokenAddress) ||
        !_isUsableText(token.name.trim(), contractAddress: tokenAddress) ||
        token.name.trim() == token.symbol.trim();
  }

  Future<Map<String, Decimal>> _loadOwnedTokenPriceMap(
    List<EvmOwnedToken> tokens, {
    required EvmChainConfig chain,
  }) async {
    final List<String> tokenAddresses = _ownedTokenAddressesForPricing(
      tokens,
      chain: chain,
    );
    if (tokenAddresses.isEmpty) {
      return const <String, Decimal>{};
    }

    final Result<Map<String, Decimal>> result = await _marketDataSource
        .fetchPrices(chainKey: chain.key, tokenAddresses: tokenAddresses);
    return result.when(
      success: (Map<String, Decimal> prices) {
        return prices.map((String key, Decimal value) {
          return MapEntry<String, Decimal>(key.trim().toLowerCase(), value);
        });
      },
      failure: (DexFailure failure) {
        DexLogger.logger('evm_asset_repository').warning(
          'Failed to load EVM market prices for ${chain.key}.',
          failure.error,
          failure.stackTrace,
        );
        return const <String, Decimal>{};
      },
    );
  }

  List<String> _ownedTokenAddressesForPricing(
    List<EvmOwnedToken> tokens, {
    required EvmChainConfig chain,
  }) {
    final Set<String> seen = <String>{};
    final List<String> addresses = <String>[];
    for (final EvmOwnedToken token in tokens) {
      if (_resolveOwnedProviderPriceUsd(token) != null) {
        continue;
      }
      final String? tokenAddress = _ownedTokenAddressForPricing(
        token,
        chain: chain,
      );
      if (tokenAddress == null || tokenAddress.isEmpty) {
        continue;
      }
      if (seen.add(tokenAddress.toLowerCase())) {
        addresses.add(tokenAddress);
      }
    }
    return List<String>.unmodifiable(addresses);
  }

  String? _ownedTokenAddressForPricing(
    EvmOwnedToken token, {
    required EvmChainConfig chain,
  }) {
    if (_isOwnedNativeToken(token, chain: chain)) {
      return _wrappedNativePriceKey(chain);
    }
    final String? tokenAddress = token.tokenAddress?.trim();
    if (tokenAddress != null && tokenAddress.isNotEmpty) {
      return tokenAddress;
    }
    return null;
  }

  bool _hasOwnedPrice({
    required EvmOwnedToken token,
    required EvmChainConfig chain,
    required Map<String, Decimal> priceMap,
  }) {
    if (_resolveOwnedProviderPriceUsd(token) != null) {
      return true;
    }

    final String? priceKey = _ownedTokenAddressForPricing(
      token,
      chain: chain,
    )?.toLowerCase();
    if (priceKey != null) {
      final Decimal? marketPrice = priceMap[priceKey];
      if (marketPrice != null && marketPrice >= Decimal.zero) {
        return true;
      }
    }

    final EvmTokenDefinition? local = _resolveLocalDefinition(token, chain);
    return local != null && local.hasPrice && local.priceUsd >= Decimal.zero;
  }

  DexAsset _ownedTokenToAsset(
    EvmOwnedToken token, {
    required EvmChainConfig chain,
    required Map<String, Decimal> priceMap,
  }) {
    final String? tokenAddress = token.tokenAddress?.trim();
    final bool isNative = _isOwnedNativeToken(token, chain: chain);
    final int decimals = token.decimals > 0 ? token.decimals : 18;
    final BigInt baseUnits =
        DexAmountUnits.decimalToBaseUnits(
          token.amount,
          decimals: decimals,
          allowTruncate: true,
        ) ??
        BigInt.zero;
    final String symbol = _resolveDisplaySymbol(
      token: token,
      isNative: isNative,
      chain: chain,
    );
    final String name = _resolveDisplayName(
      token: token,
      symbol: symbol,
      isNative: isNative,
      chain: chain,
    );

    return DexAsset(
      id: _resolveOwnedAssetId(
        token: token,
        chain: chain,
        symbol: symbol,
        tokenAddress: tokenAddress,
        isNative: isNative,
      ),
      symbol: symbol,
      name: name,
      priceUsd: _resolveOwnedPriceUsd(
        token: token,
        chain: chain,
        priceMap: priceMap,
      ),
      hasPrice: _hasOwnedPrice(token: token, chain: chain, priceMap: priceMap),
      balance: token.amount,
      balanceBaseUnits: baseUnits.toString(),
      chainKey: chain.key,
      contractAddress: isNative ? null : tokenAddress,
      iconUrl: token.tokenIcon,
      decimals: decimals,
      isNative: isNative,
    );
  }

  bool _isOwnedNativeToken(
    EvmOwnedToken token, {
    required EvmChainConfig chain,
  }) {
    return token.isNative ||
        token.symbol.trim().toUpperCase() == chain.nativeSymbol.toUpperCase();
  }

  String _resolveDisplaySymbol({
    required EvmOwnedToken token,
    required bool isNative,
    required EvmChainConfig chain,
  }) {
    final String? tokenAddress = token.tokenAddress?.trim();
    final String symbol = token.symbol.trim();
    if (_isUsableText(symbol, contractAddress: tokenAddress)) {
      return symbol;
    }
    final String name = token.name.trim();
    if (_isUsableText(name, contractAddress: tokenAddress)) {
      return name;
    }
    return isNative ? chain.nativeSymbol : 'TOKEN';
  }

  String _resolveDisplayName({
    required EvmOwnedToken token,
    required String symbol,
    required bool isNative,
    required EvmChainConfig chain,
  }) {
    final String? tokenAddress = token.tokenAddress?.trim();
    final String name = token.name.trim();
    if (_isUsableText(name, contractAddress: tokenAddress) && name != symbol) {
      return name;
    }
    if (_isUsableText(symbol, contractAddress: tokenAddress)) {
      return symbol;
    }
    return isNative ? chain.displayName : 'Unknown Token';
  }

  String _resolveOwnedAssetId({
    required EvmOwnedToken token,
    required EvmChainConfig chain,
    required String symbol,
    required String? tokenAddress,
    required bool isNative,
  }) {
    final EvmTokenDefinition? local = _resolveLocalDefinition(token, chain);
    if (isNative) {
      return local?.id ?? symbol.toLowerCase();
    }
    if (local != null) {
      return local.id;
    }
    if (tokenAddress != null && tokenAddress.isNotEmpty) {
      return tokenAddress.toLowerCase();
    }
    return symbol.toLowerCase();
  }

  Decimal _resolveOwnedPriceUsd({
    required EvmOwnedToken token,
    required EvmChainConfig chain,
    required Map<String, Decimal> priceMap,
  }) {
    final Decimal? providerPrice = _resolveOwnedProviderPriceUsd(token);
    if (providerPrice != null) {
      return providerPrice;
    }

    final String? priceKey = _ownedTokenAddressForPricing(
      token,
      chain: chain,
    )?.toLowerCase();
    if (priceKey != null) {
      final Decimal? marketPrice = priceMap[priceKey];
      if (marketPrice != null && marketPrice >= Decimal.zero) {
        return marketPrice;
      }
    }

    final EvmTokenDefinition? local = _resolveLocalDefinition(token, chain);
    return local?.priceUsd ?? Decimal.zero;
  }

  Decimal? _resolveOwnedProviderPriceUsd(EvmOwnedToken token) {
    final Decimal? priceUsd = token.priceUsd;
    if (priceUsd != null && priceUsd >= Decimal.zero) {
      return priceUsd;
    }

    final Decimal? valueUsd = token.valueUsd;
    if (valueUsd == null ||
        valueUsd < Decimal.zero ||
        token.amount <= Decimal.zero) {
      return null;
    }

    return (valueUsd / token.amount).toDecimal(scaleOnInfinitePrecision: 18);
  }

  Future<List<EvmTokenDefinition>> _enrichCatalog(
    List<EvmTokenDefinition> catalog, {
    required EvmChainConfig chain,
  }) async {
    final List<EvmTokenDefinition> metadataCatalog = await _enrichMetadata(
      catalog,
      chain: chain,
    );
    final Map<String, Decimal> prices = await _loadPriceMap(
      metadataCatalog,
      chain: chain,
    );
    if (prices.isEmpty) {
      return metadataCatalog;
    }
    return metadataCatalog
        .map((EvmTokenDefinition token) {
          return _applyPrice(token, prices, chain: chain);
        })
        .toList(growable: false);
  }

  Future<List<EvmTokenDefinition>> _enrichMetadata(
    List<EvmTokenDefinition> catalog, {
    required EvmChainConfig chain,
  }) async {
    final Map<String, EvmTokenInfo> infosByAddress = await _loadTokenInfos(
      _tokenAddresses(catalog, chain: chain),
      chain: chain,
      fallbackSymbolsByAddress: _tokenSymbolsByAddress(catalog, chain: chain),
    );
    return catalog
        .map((EvmTokenDefinition token) {
          final String? address = _tokenInfoAddress(token, chain: chain);
          if (address == null || address.isEmpty) {
            return token;
          }
          final EvmTokenInfo? info = infosByAddress[address.toLowerCase()];
          return info == null ? token : _applyTokenInfo(token, info);
        })
        .toList(growable: false);
  }

  List<String> _tokenAddresses(
    List<EvmTokenDefinition> catalog, {
    required EvmChainConfig chain,
  }) {
    final Set<String> seen = <String>{};
    final List<String> addresses = <String>[];
    for (final EvmTokenDefinition token in catalog) {
      final String? address = _tokenInfoAddress(token, chain: chain);
      if (address == null || address.isEmpty) {
        continue;
      }
      if (seen.add(address.toLowerCase())) {
        addresses.add(address);
      }
    }
    return List<String>.unmodifiable(addresses);
  }

  Map<String, String> _tokenSymbolsByAddress(
    List<EvmTokenDefinition> catalog, {
    required EvmChainConfig chain,
  }) {
    final Map<String, String> symbolsByAddress = <String, String>{};
    for (final EvmTokenDefinition token in catalog) {
      final String? address = _tokenInfoAddress(
        token,
        chain: chain,
      )?.trim().toLowerCase();
      if (address == null || address.isEmpty) {
        continue;
      }
      symbolsByAddress[address] = token.symbol.trim();
    }
    return Map<String, String>.unmodifiable(symbolsByAddress);
  }

  Map<String, EvmTokenInfo> _normalizeInfoMap(Map<String, EvmTokenInfo> input) {
    return input.map((String key, EvmTokenInfo value) {
      final String address = value.tokenAddress.trim().isNotEmpty
          ? value.tokenAddress
          : key;
      return MapEntry<String, EvmTokenInfo>(address.toLowerCase(), value);
    });
  }

  String _cacheKey({
    required EvmChainConfig chain,
    required String tokenAddress,
  }) {
    return '${chain.key.toLowerCase()}|${tokenAddress.trim().toLowerCase()}';
  }

  String? _tokenInfoAddress(
    EvmTokenDefinition token, {
    required EvmChainConfig chain,
  }) {
    final String? contractAddress = token.contractAddress?.trim();
    if (contractAddress != null && contractAddress.isNotEmpty) {
      return contractAddress;
    }
    if (!token.isNative) {
      return null;
    }
    return _wrappedNativeInfoKey(chain);
  }

  EvmTokenDefinition _applyTokenInfo(
    EvmTokenDefinition token,
    EvmTokenInfo info,
  ) {
    final String symbol = _resolveSymbol(
      current: token.symbol,
      fallback: info.symbol,
      contractAddress: token.contractAddress,
    );
    final String name = _resolveName(
      current: token.name,
      fallback: info.name,
      symbol: symbol,
      contractAddress: token.contractAddress,
    );
    final int decimals = info.decimals > 0 ? info.decimals : token.decimals;
    final String? iconUrl = _resolveIconUrl(
      current: token.iconUrl,
      fallback: info.tokenIcon,
    );
    return EvmTokenDefinition(
      id: token.id,
      symbol: symbol,
      name: name,
      decimals: decimals,
      priceUsd: token.priceUsd,
      hasPrice: token.hasPrice,
      contractAddress: token.contractAddress,
      iconUrl: iconUrl,
      isNative: token.isNative,
    );
  }

  Future<Map<String, Decimal>> _loadPriceMap(
    List<EvmTokenDefinition> catalog, {
    required EvmChainConfig chain,
  }) async {
    final List<String> tokenAddresses = _tokenAddressesForPricing(
      catalog,
      chain: chain,
    );
    if (tokenAddresses.isEmpty) {
      return const <String, Decimal>{};
    }

    final Result<Map<String, Decimal>> result = await _marketDataSource
        .fetchPrices(chainKey: chain.key, tokenAddresses: tokenAddresses);
    return result.when(
      success: (Map<String, Decimal> prices) =>
          prices.map((String key, Decimal value) {
            return MapEntry<String, Decimal>(key.trim().toLowerCase(), value);
          }),
      failure: (DexFailure failure) {
        DexLogger.logger('evm_asset_repository').warning(
          'Failed to load EVM market prices for ${chain.key}.',
          failure.error,
          failure.stackTrace,
        );
        return const <String, Decimal>{};
      },
    );
  }

  List<String> _tokenAddressesForPricing(
    List<EvmTokenDefinition> catalog, {
    required EvmChainConfig chain,
  }) {
    final Set<String> seen = <String>{};
    final List<String> addresses = <String>[];
    for (final EvmTokenDefinition token in catalog) {
      final String? address =
          token.contractAddress?.trim() ??
          (token.isNative ? _wrappedNativePriceKey(chain) : null);
      if (address == null || address.isEmpty) {
        continue;
      }
      if (seen.add(address.toLowerCase())) {
        addresses.add(address);
      }
    }
    return List<String>.unmodifiable(addresses);
  }

  EvmTokenDefinition _applyPrice(
    EvmTokenDefinition token,
    Map<String, Decimal> prices, {
    required EvmChainConfig chain,
  }) {
    final String? priceKey =
        token.contractAddress?.trim().toLowerCase() ??
        _wrappedNativePriceKey(chain);
    if (priceKey == null || priceKey.isEmpty) {
      return token;
    }
    final Decimal? price = prices[priceKey];
    if (price == null || price < Decimal.zero) {
      return token;
    }
    return EvmTokenDefinition(
      id: token.id,
      symbol: token.symbol,
      name: token.name,
      decimals: token.decimals,
      priceUsd: price,
      hasPrice: true,
      contractAddress: token.contractAddress,
      iconUrl: token.iconUrl,
      isNative: token.isNative,
    );
  }

  String? _wrappedNativeInfoKey(EvmChainConfig chain) {
    return switch (chain.key) {
      EvmChainRegistry.hskMainnetKey =>
        EvmTokenCatalog.hskWrappedNativeAddress.toLowerCase(),
      _ => null,
    };
  }

  String? _wrappedNativePriceKey(EvmChainConfig chain) {
    return _wrappedNativeInfoKey(chain);
  }

  String _resolveSymbol({
    required String current,
    required String fallback,
    required String? contractAddress,
  }) {
    final String normalizedCurrent = current.trim();
    if (_isUsableText(normalizedCurrent, contractAddress: contractAddress)) {
      return normalizedCurrent;
    }

    final String normalizedFallback = fallback.trim();
    if (_isUsableText(normalizedFallback, contractAddress: contractAddress)) {
      return normalizedFallback;
    }
    return normalizedCurrent.isEmpty ? 'TOKEN' : normalizedCurrent;
  }

  String _resolveName({
    required String current,
    required String fallback,
    required String symbol,
    required String? contractAddress,
  }) {
    final String normalizedCurrent = current.trim();
    if (_isUsableText(normalizedCurrent, contractAddress: contractAddress) &&
        normalizedCurrent != symbol) {
      return normalizedCurrent;
    }

    final String normalizedFallback = fallback.trim();
    if (_isUsableText(normalizedFallback, contractAddress: contractAddress) &&
        normalizedFallback != symbol) {
      return normalizedFallback;
    }
    return symbol;
  }

  String? _resolveIconUrl({
    required String? current,
    required String? fallback,
  }) {
    final String? normalizedCurrent = _normalizeIconUrl(current);
    if (normalizedCurrent != null) {
      return normalizedCurrent;
    }
    return _normalizeIconUrl(fallback);
  }

  String? _normalizeIconUrl(String? value) {
    if (value == null) {
      return null;
    }
    final String normalized = value.trim();
    if (normalized.isEmpty) {
      return null;
    }
    return normalized;
  }

  bool _isUsableText(String value, {required String? contractAddress}) {
    if (value.isEmpty) {
      return false;
    }
    if (value == 'UNKNOWN') {
      return false;
    }
    final String? normalizedAddress = contractAddress?.trim().toLowerCase();
    if (normalizedAddress != null &&
        normalizedAddress.isNotEmpty &&
        value.toLowerCase() == normalizedAddress) {
      return false;
    }
    return true;
  }

  Web3Client _clientFor(EvmChainConfig chain) {
    return _clients.putIfAbsent(chain.key, () => _clientFactory(chain));
  }

  Future<DexAsset> _fetchTokenAsset(
    EvmTokenDefinition token, {
    required EvmChainConfig chain,
    required EthereumAddress owner,
    required Web3Client client,
  }) async {
    try {
      final BigInt rawBalance = token.isNative
          ? await _nativeBalanceReader(client: client, owner: owner)
          : await _erc20BalanceReader(
              token: token,
              owner: owner,
              client: client,
            );
      return _toAsset(
        token,
        chain: chain,
        balance: DexAmountUnits.baseUnitsToDecimal(
          rawBalance,
          decimals: token.decimals,
        ),
        balanceBaseUnits: rawBalance.toString(),
      );
    } catch (error, stackTrace) {
      DexLogger.logger('evm_asset_repository').warning(
        'Failed to load ${token.symbol} balance on ${chain.key}.',
        error,
        stackTrace,
      );
      return _toAsset(
        token,
        chain: chain,
        balance: Decimal.zero,
        balanceBaseUnits: '0',
      );
    }
  }

  static Future<BigInt> _readNativeBalanceBaseUnits({
    required Web3Client client,
    required EthereumAddress owner,
  }) async {
    final EtherAmount amount = await client.getBalance(owner);
    return amount.getInWei;
  }

  static Future<BigInt> _readErc20BalanceBaseUnits({
    required EvmTokenDefinition token,
    required EthereumAddress owner,
    required Web3Client client,
  }) async {
    final String? contractAddress = token.contractAddress;
    if (contractAddress == null || contractAddress.isEmpty) {
      return BigInt.zero;
    }

    final DeployedContract contract = DeployedContract(
      ContractAbi.fromJson(_erc20BalanceOfAbi, token.symbol),
      EthereumAddress.fromHex(contractAddress),
    );
    final ContractFunction balanceOf = contract.function('balanceOf');
    final List<dynamic> response = await client.call(
      contract: contract,
      function: balanceOf,
      params: <dynamic>[owner],
    );
    if (response.isEmpty) {
      return BigInt.zero;
    }

    return response.first is BigInt ? response.first as BigInt : BigInt.zero;
  }

  DexAsset _toAsset(
    EvmTokenDefinition token, {
    required EvmChainConfig chain,
    required Decimal balance,
    required String balanceBaseUnits,
  }) {
    return DexAsset(
      id: token.id,
      symbol: token.symbol,
      name: token.name,
      priceUsd: token.priceUsd,
      hasPrice: token.hasPrice,
      balance: balance,
      balanceBaseUnits: balanceBaseUnits,
      chainKey: chain.key,
      contractAddress: token.contractAddress,
      iconUrl: token.iconUrl,
      decimals: token.decimals,
      isNative: token.isNative,
    );
  }

  static Web3Client _defaultClientFactory(EvmChainConfig chain) {
    return Web3Client(chain.rpcUrl, http.Client());
  }
}
