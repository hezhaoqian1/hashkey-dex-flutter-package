import 'package:freezed_annotation/freezed_annotation.dart';

import '../../env/dex_environment.dart';

part 'evm_chain.freezed.dart';

/// Immutable EVM chain metadata used by wallet and signing flows.
@freezed
abstract class EvmChainConfig with _$EvmChainConfig {
  const factory EvmChainConfig({
    required String key,
    required String displayName,
    required int chainId,
    required String rpcUrl,
    required String nativeSymbol,
  }) = _EvmChainConfig;
}

/// Default EVM chains known by the SDK.
///
/// New EVM chains can be added without changing account logic.
final class EvmChainRegistry {
  const EvmChainRegistry._();

  static const String hskMainnetKey = 'hsk-mainnet';
  static const String hskTestnetKey = 'hsk-testnet';
  static const String ethereumMainnetKey = 'ethereum-mainnet';
  static const String arbitrumMainnetKey = 'arbitrum-mainnet';
  static const String bscMainnetKey = 'bsc-mainnet';
  static const String baseMainnetKey = 'base-mainnet';

  static EvmChainConfig get hskMainnet => EvmChainConfig(
    key: hskMainnetKey,
    displayName: 'HashKey Mainnet',
    chainId: 177,
    rpcUrl: DexEnvironment.current.hskRpcUrl,
    nativeSymbol: 'HSK',
  );

  static EvmChainConfig get hskTestnet => EvmChainConfig(
    key: hskTestnetKey,
    displayName: 'HashKey Chain Testnet',
    chainId: 133,
    rpcUrl: DexEnvironment.current.hskTestnetRpcUrl,
    nativeSymbol: 'HSK',
  );

  static EvmChainConfig get ethereumMainnet => EvmChainConfig(
    key: ethereumMainnetKey,
    displayName: 'Ethereum Mainnet',
    chainId: 1,
    rpcUrl: DexEnvironment.current.ethereumRpcUrl,
    nativeSymbol: 'ETH',
  );

  static EvmChainConfig get arbitrumMainnet => EvmChainConfig(
    key: arbitrumMainnetKey,
    displayName: 'Arbitrum One',
    chainId: 42161,
    rpcUrl: DexEnvironment.current.arbitrumRpcUrl,
    nativeSymbol: 'ETH',
  );

  static EvmChainConfig get bscMainnet => EvmChainConfig(
    key: bscMainnetKey,
    displayName: 'BNB Smart Chain',
    chainId: 56,
    rpcUrl: DexEnvironment.current.bscRpcUrl,
    nativeSymbol: 'BNB',
  );

  static EvmChainConfig get baseMainnet => EvmChainConfig(
    key: baseMainnetKey,
    displayName: 'Base',
    chainId: 8453,
    rpcUrl: DexEnvironment.current.baseRpcUrl,
    nativeSymbol: 'ETH',
  );

  static const String defaultChainKey = hskMainnetKey;

  static List<EvmChainConfig> get defaults => <EvmChainConfig>[
    hskMainnet,
    hskTestnet,
    ethereumMainnet,
    arbitrumMainnet,
    bscMainnet,
    baseMainnet,
  ];

  static EvmChainConfig resolve(String? key) {
    final String normalized = key?.trim().toLowerCase() ?? defaultChainKey;
    for (final EvmChainConfig chain in defaults) {
      if (chain.key.toLowerCase() == normalized) {
        return chain;
      }
    }
    return hskMainnet;
  }

  static EvmChainConfig? resolveByChainId(int chainId) {
    for (final EvmChainConfig chain in defaults) {
      if (chain.chainId == chainId) {
        return chain;
      }
    }
    return null;
  }
}
