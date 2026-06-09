import '../../../core/result.dart';
import 'asset_chain_keys.dart';
import 'asset_model.dart';
import 'asset_repository.dart';
import 'evm_dex_asset_repository.dart';

/// Routes asset loading to the correct chain repository.
final class MultiChainDexAssetRepository
    implements DexAssetRepository, DisposableDexAssetRepository {
  MultiChainDexAssetRepository({
    DexAssetRepository? evmRepository,
  }) : _evmRepository = evmRepository ?? EvmDexAssetRepository();

  final DexAssetRepository _evmRepository;

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) {
    if (DexAssetChainKeys.isSolana(chainKey)) {
      return Future<Result<List<DexAsset>>>.value(
        const Success<List<DexAsset>>(<DexAsset>[]),
      );
    }
    return _evmRepository.fetchAssets(
      chainKey: chainKey,
      walletAddress: walletAddress,
    );
  }

  @override
  Future<void> dispose() async {
    await _disposeIfSupported(_evmRepository);
  }

  static Future<void> _disposeIfSupported(DexAssetRepository repository) {
    if (repository case DisposableDexAssetRepository disposable) {
      return disposable.dispose();
    }
    return Future<void>.value();
  }
}
