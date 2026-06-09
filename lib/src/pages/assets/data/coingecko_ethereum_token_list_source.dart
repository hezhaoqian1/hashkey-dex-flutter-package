import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/result.dart';
import 'asset_chain_keys.dart';

typedef CoinGeckoTokenListGet =
    Future<http.Response> Function(Uri uri, {Map<String, String>? headers});

const bool defaultEnableCoinGeckoTokenListFallback = true;

const Duration defaultCoinGeckoTokenListCacheTtl = Duration(hours: 24);

const int _ethereumMainnetChainId = 1;

final RegExp _evmAddressPattern = RegExp(r'^0x[0-9a-f]{40}$');

final class EvmTokenIconFallbackRequest {
  const EvmTokenIconFallbackRequest({
    required this.tokenAddress,
    required this.symbol,
  });

  final String tokenAddress;
  final String symbol;
}

abstract interface class EvmTokenIconFallbackSource {
  Future<Result<Map<String, String>>> fetchTokenIcons({
    required String chainKey,
    required List<EvmTokenIconFallbackRequest> tokens,
  });
}

/// Loads public Ethereum token icons from CoinGecko as a UI-only fallback.
final class CoinGeckoEthereumTokenListSource
    implements EvmTokenIconFallbackSource {
  CoinGeckoEthereumTokenListSource({
    CoinGeckoTokenListGet? get,
    DateTime Function()? now,
    Duration cacheTtl = defaultCoinGeckoTokenListCacheTtl,
  }) : _get = get ?? http.get,
       _now = now ?? DateTime.now,
       _cacheTtl = cacheTtl;

  static final Uri _ethereumTokenListUri = Uri.https(
    'tokens.coingecko.com',
    '/ethereum/all.json',
  );

  final CoinGeckoTokenListGet _get;
  final DateTime Function() _now;
  final Duration _cacheTtl;

  Map<String, String>? _cachedIconsBySymbol;
  DateTime? _cachedAt;
  Future<Map<String, String>>? _pendingLoad;

  @override
  Future<Result<Map<String, String>>> fetchTokenIcons({
    required String chainKey,
    required List<EvmTokenIconFallbackRequest> tokens,
  }) async {
    if (!_supportsChain(chainKey)) {
      return const Success<Map<String, String>>(<String, String>{});
    }

    final List<EvmTokenIconFallbackRequest> requests = tokens
        .where((EvmTokenIconFallbackRequest token) {
          return _isEvmAddress(token.tokenAddress) &&
              token.symbol.trim().isNotEmpty;
        })
        .toList(growable: false);
    if (requests.isEmpty) {
      return const Success<Map<String, String>>(<String, String>{});
    }

    final Map<String, String> iconsBySymbol = await _loadIconMap();
    final Map<String, String> matches = <String, String>{};
    for (final EvmTokenIconFallbackRequest token in requests) {
      final String? iconUrl = iconsBySymbol[_normalizeSymbol(token.symbol)];
      if (iconUrl != null) {
        matches[token.tokenAddress.trim().toLowerCase()] = iconUrl;
      }
    }
    return Success<Map<String, String>>(Map.unmodifiable(matches));
  }

  Future<Map<String, String>> _loadIconMap() async {
    final DateTime now = _now();
    final Map<String, String>? cached = _cachedIconsBySymbol;
    final DateTime? cachedAt = _cachedAt;
    if (cached != null &&
        cachedAt != null &&
        now.difference(cachedAt) < _cacheTtl) {
      return cached;
    }

    final Future<Map<String, String>>? pendingLoad = _pendingLoad;
    if (pendingLoad != null) {
      return pendingLoad;
    }

    final Future<Map<String, String>> load = _fetchIconMap();
    _pendingLoad = load;
    try {
      final Map<String, String> tokens = await load;
      _cachedIconsBySymbol = tokens;
      _cachedAt = now;
      return tokens;
    } finally {
      if (identical(_pendingLoad, load)) {
        _pendingLoad = null;
      }
    }
  }

  Future<Map<String, String>> _fetchIconMap() async {
    try {
      final http.Response response = await _get(
        _ethereumTokenListUri,
        headers: const <String, String>{
          'accept': 'application/json',
          'user-agent': 'dex-token-list-fallback/1.0',
        },
      ).timeout(const Duration(seconds: 10));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return const <String, String>{};
      }

      final Object? decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        return const <String, String>{};
      }

      final Object? rawTokens = decoded['tokens'];
      if (rawTokens is! List<dynamic>) {
        return const <String, String>{};
      }

      final Map<String, String> iconsBySymbol = <String, String>{};
      for (final Map<String, dynamic> token
          in rawTokens.whereType<Map<String, dynamic>>()) {
        final (String, String)? entry = _parseTokenIcon(token);
        if (entry != null) {
          final (String symbol, String iconUrl) = entry;
          iconsBySymbol.putIfAbsent(symbol, () => iconUrl);
        }
      }
      return Map.unmodifiable(iconsBySymbol);
    } catch (_) {
      return const <String, String>{};
    }
  }

  (String symbol, String iconUrl)? _parseTokenIcon(Map<String, dynamic> token) {
    if (_readInt(token['chainId']) != _ethereumMainnetChainId) {
      return null;
    }

    final String address = _readString(token['address']).toLowerCase();
    if (!_isEvmAddress(address)) {
      return null;
    }

    final String symbol = _readString(token['symbol']);
    final String logoUri = _readString(token['logoURI']);
    if (symbol.isEmpty || !_isHttpsUri(logoUri)) {
      return null;
    }

    return (_normalizeSymbol(symbol), logoUri);
  }

  static String _readString(Object? value) {
    return value is String ? value.trim() : '';
  }

  static int? _readInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value.trim());
    }
    return null;
  }

  static bool _isEvmAddress(String value) {
    return _evmAddressPattern.hasMatch(value.trim().toLowerCase());
  }

  static bool _isHttpsUri(String value) {
    final Uri? uri = Uri.tryParse(value.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  }

  static String _normalizeSymbol(String value) {
    return value.trim().toUpperCase();
  }

  static bool _supportsChain(String chainKey) {
    final String normalized = chainKey.trim().toLowerCase();
    return normalized == DexAssetChainKeys.ethereumMainnet ||
        normalized == DexAssetChainKeys.hskMainnet;
  }
}
