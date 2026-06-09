import '../../../core/result.dart';
import 'asset_model.dart';

abstract interface class DexAssetRepository {
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  });
}

/// Optional lifecycle contract for repositories holding disposable resources.
abstract interface class DisposableDexAssetRepository {
  Future<void> dispose();
}
