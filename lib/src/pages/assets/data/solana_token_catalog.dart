import 'package:freezed_annotation/freezed_annotation.dart';

part 'solana_token_catalog.freezed.dart';

/// Lightweight Solana token metadata fallback for well-known mints.
@freezed
abstract class SolanaTokenMetadata with _$SolanaTokenMetadata {
  const factory SolanaTokenMetadata({
    required String symbol,
    required String name,
    required int decimals,
  }) = _SolanaTokenMetadata;
}

/// Local token catalog used when remote metadata is missing.
final class SolanaTokenCatalog {
  const SolanaTokenCatalog._();

  static const Map<String, SolanaTokenMetadata> _byAddress =
      <String, SolanaTokenMetadata>{
        'so11111111111111111111111111111111111111112': SolanaTokenMetadata(
          symbol: 'SOL',
          name: 'Solana',
          decimals: 9,
        ),
        'epjfwdd5aufqssqem2qn1xzybapc8g4weggkzwytdt1v': SolanaTokenMetadata(
          symbol: 'USDC',
          name: 'USD Coin',
          decimals: 6,
        ),
        'es9vmfrzacermjfrf4h2fsedswohz6bmuip2f4jkf8x': SolanaTokenMetadata(
          symbol: 'USDT',
          name: 'Tether USD',
          decimals: 6,
        ),
      };

  static SolanaTokenMetadata? resolve(String tokenAddress) {
    final String normalized = tokenAddress.trim().toLowerCase();
    if (normalized.isEmpty) {
      return null;
    }
    return _byAddress[normalized];
  }
}
