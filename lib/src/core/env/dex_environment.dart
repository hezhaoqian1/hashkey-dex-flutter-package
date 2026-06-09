import 'package:flutter/foundation.dart';

const String _dexEnvironmentKey = 'DEX_ENV';
const String _dexEnvironmentValue = String.fromEnvironment(
  _dexEnvironmentKey,
  defaultValue: '',
);
const String _qaApiBaseUrl = String.fromEnvironment(
  'DEX_QA_API_BASE_URL',
  defaultValue: 'https://api.example.invalid',
);
const String _prodApiBaseUrl = String.fromEnvironment(
  'DEX_PROD_API_BASE_URL',
  defaultValue: 'https://wallet-api.example.invalid',
);
const String _hskMainnetChainKey = 'hsk-mainnet';
const String _hskTestnetChainKey = 'hsk-testnet';
const String _ethereumMainnetChainKey = 'ethereum-mainnet';
const String _arbitrumMainnetChainKey = 'arbitrum-mainnet';
const String _bscMainnetChainKey = 'bsc-mainnet';
const String _baseMainnetChainKey = 'base-mainnet';

/// Supported backend environments for Dex network and chain configuration.
enum DexEnvironmentType { qa, prod }

/// Immutable environment settings resolved once at app startup.
final class DexEnvironment {
  const DexEnvironment({
    required this.type,
    required this.apiBaseUrl,
    required this.refreshPath,
    required this.solanaRpcUrl,
    required this.solanaFallbackRpcUrls,
    required this.hskRpcUrl,
    required this.hskTestnetRpcUrl,
    required this.ethereumRpcUrl,
    required this.arbitrumRpcUrl,
    required this.bscRpcUrl,
    required this.baseRpcUrl,
  });

  static const DexEnvironment qa = DexEnvironment(
    type: DexEnvironmentType.qa,
    apiBaseUrl: _qaApiBaseUrl,
    refreshPath: '/v1/account/auth/refresh',
    solanaRpcUrl: 'https://api.mainnet-beta.solana.com',
    solanaFallbackRpcUrls: <String>[
      'https://api.mainnet-beta.solana.com',
      'https://solana-rpc.publicnode.com',
    ],
    hskRpcUrl: 'https://mainnet.hsk.xyz',
    hskTestnetRpcUrl: 'https://testnet.hsk.xyz',
    ethereumRpcUrl: 'https://ethereum-rpc.publicnode.com',
    arbitrumRpcUrl: 'https://arbitrum-one-rpc.publicnode.com',
    bscRpcUrl: 'https://bsc-rpc.publicnode.com',
    baseRpcUrl: 'https://base-rpc.publicnode.com',
  );

  static const DexEnvironment prod = DexEnvironment(
    type: DexEnvironmentType.prod,
    apiBaseUrl: _prodApiBaseUrl,
    refreshPath: '/v1/account/auth/refresh',
    solanaRpcUrl: 'https://api.mainnet-beta.solana.com',
    solanaFallbackRpcUrls: <String>[
      'https://api.mainnet-beta.solana.com',
      'https://solana-rpc.publicnode.com',
    ],
    hskRpcUrl: 'https://mainnet.hsk.xyz',
    hskTestnetRpcUrl: 'https://testnet.hsk.xyz',
    ethereumRpcUrl: 'https://ethereum-rpc.publicnode.com',
    arbitrumRpcUrl: 'https://arbitrum-one-rpc.publicnode.com',
    bscRpcUrl: 'https://bsc-rpc.publicnode.com',
    baseRpcUrl: 'https://base-rpc.publicnode.com',
  );

  /// Currently selected environment resolved from `DEX_ENV` or build mode.
  static DexEnvironment get current =>
      resolveCurrent(_dexEnvironmentValue, isReleaseMode: kReleaseMode);

  final DexEnvironmentType type;
  final String apiBaseUrl;
  final String refreshPath;
  final String solanaRpcUrl;
  final List<String> solanaFallbackRpcUrls;
  final String hskRpcUrl;
  final String hskTestnetRpcUrl;
  final String ethereumRpcUrl;
  final String arbitrumRpcUrl;
  final String bscRpcUrl;
  final String baseRpcUrl;

  static DexEnvironment resolve(String? value) {
    final String normalized = value?.trim().toLowerCase() ?? qa.name;
    return switch (normalized) {
      'prod' || 'prd' || 'production' => prod,
      _ => qa,
    };
  }

  static DexEnvironment resolveCurrent(
    String? overrideValue, {
    required bool isReleaseMode,
  }) {
    final String normalized = overrideValue?.trim().toLowerCase() ?? '';
    if (normalized.isNotEmpty) {
      return resolve(normalized);
    }
    return isReleaseMode ? prod : qa;
  }

  String evmRpcUrlFor(String? chainKey) {
    final String normalized =
        chainKey?.trim().toLowerCase() ?? _hskMainnetChainKey;
    return switch (normalized) {
      _hskTestnetChainKey => hskTestnetRpcUrl,
      _ethereumMainnetChainKey => ethereumRpcUrl,
      _arbitrumMainnetChainKey => arbitrumRpcUrl,
      _bscMainnetChainKey => bscRpcUrl,
      _baseMainnetChainKey => baseRpcUrl,
      _ => hskRpcUrl,
    };
  }

  String get name => type.name;
}
