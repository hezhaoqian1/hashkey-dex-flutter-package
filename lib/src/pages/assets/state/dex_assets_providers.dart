import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/dex_logger.dart';
import '../../../core/result.dart';
import '../data/asset_model.dart';
import '../data/asset_repository.dart';
import '../data/multi_chain_dex_asset_repository.dart';
import 'dex_assets_state.dart';

final Provider<DexAssetRepository> dexAssetRepositoryProvider =
    Provider<DexAssetRepository>((Ref ref) {
      final DexAssetRepository repository = MultiChainDexAssetRepository();
      ref.onDispose(() {
        if (repository case DisposableDexAssetRepository disposable) {
          unawaited(disposable.dispose());
        }
      });
      return repository;
    });

final NotifierProvider<DexAssetsNotifier, DexAssetsState>
dexAssetsNotifierProvider = NotifierProvider<DexAssetsNotifier, DexAssetsState>(
  DexAssetsNotifier.new,
);

final class DexAssetsNotifier extends Notifier<DexAssetsState> {
  int _latestRequestId = 0;
  final Map<String, List<DexAsset>> _cache = <String, List<DexAsset>>{};
  final Map<String, Future<Result<List<DexAsset>>>> _inFlightRequests =
      <String, Future<Result<List<DexAsset>>>>{};

  @override
  DexAssetsState build() {
    return DexAssetsState.idle();
  }

  Future<void> loadAssets({
    required String chainKey,
    String? walletAddress,
    bool showLoading = true,
  }) async {
    final int requestId = ++_latestRequestId;
    final String cacheKey = _cacheKey(chainKey, walletAddress);
    final List<DexAsset>? cached = _cache[cacheKey];

    if (showLoading) {
      state = DexAssetsState.loading();
    } else if (cached != null) {
      state = DexAssetsState.success(assets: cached);
    }

    final Result<List<DexAsset>> result = await _fetchAssets(
      cacheKey: cacheKey,
      chainKey: chainKey,
      walletAddress: walletAddress,
    );

    if (requestId != _latestRequestId) {
      return;
    }

    state = result.when(
      success: (List<DexAsset> assets) {
        _cache[cacheKey] = List<DexAsset>.unmodifiable(assets);
        DexLogger.logger(
          'assets',
        ).fine('Loaded ${assets.length} assets from $chainKey');
        return DexAssetsState.success(assets: assets);
      },
      failure: (DexFailure failure) {
        if (!showLoading && cached != null) {
          DexLogger.logger('assets').warning(
            'Failed to refresh assets from $chainKey, keep cached value.',
            failure.error,
            failure.stackTrace,
          );
          return DexAssetsState.success(assets: cached);
        }
        DexLogger.logger(
          'assets',
        ).warning('Failed to load assets', failure.error, failure.stackTrace);
        return DexAssetsState.failure(message: failure.message);
      },
    );
  }

  Future<void> prefetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    final String cacheKey = _cacheKey(chainKey, walletAddress);
    final Result<List<DexAsset>> result = await _fetchAssets(
      cacheKey: cacheKey,
      chainKey: chainKey,
      walletAddress: walletAddress,
    );

    result.when(
      success: (List<DexAsset> assets) {
        _cache[cacheKey] = List<DexAsset>.unmodifiable(assets);
        DexLogger.logger(
          'assets',
        ).fine('Prefetched ${assets.length} assets from $chainKey');
      },
      failure: (DexFailure failure) {
        DexLogger.logger('assets').warning(
          'Failed to prefetch assets',
          failure.error,
          failure.stackTrace,
        );
      },
    );
  }

  String _cacheKey(String chainKey, String? walletAddress) {
    final String normalizedChain = chainKey.trim().toLowerCase();
    final String normalizedAddress = walletAddress?.trim().toLowerCase() ?? '';
    return '$normalizedChain|$normalizedAddress';
  }

  Future<Result<List<DexAsset>>> _fetchAssets({
    required String cacheKey,
    required String chainKey,
    String? walletAddress,
  }) {
    final Future<Result<List<DexAsset>>>? inFlight =
        _inFlightRequests[cacheKey];
    if (inFlight != null) {
      return inFlight;
    }

    late final Future<Result<List<DexAsset>>> request;
    request = ref
        .read(dexAssetRepositoryProvider)
        .fetchAssets(chainKey: chainKey, walletAddress: walletAddress)
        .whenComplete(() {
          if (identical(_inFlightRequests[cacheKey], request)) {
            _inFlightRequests.remove(cacheKey);
          }
        });
    _inFlightRequests[cacheKey] = request;
    return request;
  }
}
