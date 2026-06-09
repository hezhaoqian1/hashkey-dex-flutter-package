import 'package:decimal/decimal.dart';

import '../../../core/result.dart';
import 'asset_chain_keys.dart';
import 'asset_model.dart';
import 'asset_repository.dart';

final class InMemoryDexAssetRepository implements DexAssetRepository {
  InMemoryDexAssetRepository({List<DexAsset>? assets})
    : _assets = List.unmodifiable(assets ?? _defaultAssets);

  final List<DexAsset> _assets;

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    final List<DexAsset> matched = _assets
        .where((DexAsset asset) => asset.chainKey == chainKey)
        .toList(growable: false);
    if (matched.isNotEmpty) {
      return Success<List<DexAsset>>(matched);
    }
    return Success<List<DexAsset>>(_assets);
  }
}

final List<DexAsset> _defaultAssets = <DexAsset>[
  DexAsset(
    id: 'hsk',
    symbol: 'HSK',
    name: 'HashKey',
    priceUsd: Decimal.zero,
    hasPrice: false,
    balance: Decimal.zero,
    balanceBaseUnits: '0',
    chainKey: DexAssetChainKeys.hskMainnet,
    isNative: true,
  ),
  DexAsset(
    id: 'sol',
    symbol: 'SOL',
    name: 'Solana',
    priceUsd: Decimal.zero,
    hasPrice: false,
    balance: Decimal.zero,
    balanceBaseUnits: '0',
    chainKey: DexAssetChainKeys.solanaMainnet,
    decimals: 9,
    isNative: true,
  ),
];
