import '../../../core/result.dart';
import 'asset_model.dart';
import 'asset_repository.dart';

/// Solana asset loading is temporarily disabled for this package build.
final class SolanaDexAssetRepository implements DexAssetRepository {
  SolanaDexAssetRepository({
    Object? rpcClient,
    List<String>? rpcUrls,
    Object? byOwnerSource,
    Object? marketDataSource,
    Object? tokenInfoSource,
    Object? balanceReader,
  });

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    return const Success<List<DexAsset>>(<DexAsset>[]);
  }
}
