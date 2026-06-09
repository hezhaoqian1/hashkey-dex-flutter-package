import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/chain/evm/evm_chain.dart';

part 'evm_token_catalog.freezed.dart';

/// Token metadata used by the EVM assets repository.
@freezed
abstract class EvmTokenDefinition with _$EvmTokenDefinition {
  const factory EvmTokenDefinition({
    required String id,
    required String symbol,
    required String name,
    required int decimals,
    required Decimal priceUsd,
    @Default(false) bool hasPrice,
    String? contractAddress,
    String? iconUrl,
    @Default(false) bool isNative,
  }) = _EvmTokenDefinition;
}

/// Returns a per-chain asset list for native and ERC-20 tokens.
final class EvmTokenCatalog {
  const EvmTokenCatalog._();

  static const String hskWrappedNativeAddress =
      '0xB210D2120d57b758EE163cFfb43e73728c471Cf1';

  static List<EvmTokenDefinition> forChain(EvmChainConfig chain) {
    return switch (chain.key) {
      EvmChainRegistry.hskMainnetKey => <EvmTokenDefinition>[
        EvmTokenDefinition(
          id: 'hsk',
          symbol: 'HSK',
          name: 'HashKey',
          decimals: 18,
          priceUsd: Decimal.zero,
          isNative: true,
        ),
      ],
      EvmChainRegistry.ethereumMainnetKey => <EvmTokenDefinition>[
        EvmTokenDefinition(
          id: 'eth',
          symbol: 'ETH',
          name: 'Ethereum',
          decimals: 18,
          priceUsd: Decimal.zero,
          isNative: true,
        ),
        EvmTokenDefinition(
          id: 'usdc',
          symbol: 'USDC',
          name: 'USD Coin',
          decimals: 6,
          priceUsd: Decimal.one,
          contractAddress: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48',
        ),
        EvmTokenDefinition(
          id: 'usdt',
          symbol: 'USDT',
          name: 'Tether USD',
          decimals: 6,
          priceUsd: Decimal.one,
          contractAddress: '0xdAC17F958D2ee523a2206206994597C13D831ec7',
        ),
      ],
      _ => <EvmTokenDefinition>[
        EvmTokenDefinition(
          id: chain.nativeSymbol.toLowerCase(),
          symbol: chain.nativeSymbol,
          name: chain.displayName,
          decimals: 18,
          priceUsd: Decimal.zero,
          isNative: true,
        ),
      ],
    };
  }
}
