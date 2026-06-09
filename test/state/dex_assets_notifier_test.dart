import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:decimal/decimal.dart';

import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_model.dart';
import 'package:dex/src/pages/assets/data/asset_repository.dart';
import 'package:dex/src/pages/assets/state/dex_assets_providers.dart';
import 'package:dex/src/pages/assets/state/dex_assets_state.dart';

void main() {
  test('DexAssetsNotifier emits success state', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        dexAssetRepositoryProvider.overrideWithValue(_FakeRepository.success()),
      ],
    );
    addTearDown(container.dispose);

    await container
        .read(dexAssetsNotifierProvider.notifier)
        .loadAssets(chainKey: EvmChainRegistry.hskMainnetKey);

    final DexAssetsState state = container.read(dexAssetsNotifierProvider);
    expect(state.status, DexAssetsStatus.success);
    expect(state.assets, isNotEmpty);
  });

  test('DexAssetsNotifier emits failure state', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        dexAssetRepositoryProvider.overrideWithValue(_FakeRepository.failure()),
      ],
    );
    addTearDown(container.dispose);

    await container
        .read(dexAssetsNotifierProvider.notifier)
        .loadAssets(chainKey: EvmChainRegistry.hskMainnetKey);

    final DexAssetsState state = container.read(dexAssetsNotifierProvider);
    expect(state.status, DexAssetsStatus.failure);
    expect(state.message, 'network down');
  });

  test(
    'DexAssetsNotifier reuses in-flight requests for the same wallet',
    () async {
      final _PendingRepository repository = _PendingRepository();
      final ProviderContainer container = ProviderContainer(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
      );
      addTearDown(container.dispose);

      final DexAssetsNotifier notifier = container.read(
        dexAssetsNotifierProvider.notifier,
      );
      final Future<void> load = notifier.loadAssets(
        chainKey: EvmChainRegistry.hskMainnetKey,
        walletAddress: '0xabc',
        showLoading: false,
      );
      final Future<void> prefetch = notifier.prefetchAssets(
        chainKey: EvmChainRegistry.hskMainnetKey,
        walletAddress: '0xabc',
      );

      await Future<void>.delayed(Duration.zero);
      expect(repository.callCount, 1);

      repository.completeSuccess();
      await Future.wait(<Future<void>>[load, prefetch]);

      final DexAssetsState state = container.read(dexAssetsNotifierProvider);
      expect(state.status, DexAssetsStatus.success);
      expect(repository.callCount, 1);
    },
  );

  test(
    'DexAssetsNotifier reuses overlapping reloads for the same wallet',
    () async {
      final _PendingRepository repository = _PendingRepository();
      final ProviderContainer container = ProviderContainer(
        overrides: [dexAssetRepositoryProvider.overrideWithValue(repository)],
      );
      addTearDown(container.dispose);

      final DexAssetsNotifier notifier = container.read(
        dexAssetsNotifierProvider.notifier,
      );
      final Future<void> firstLoad = notifier.loadAssets(
        chainKey: EvmChainRegistry.hskMainnetKey,
        walletAddress: '0xabc',
        showLoading: false,
      );
      final Future<void> secondLoad = notifier.loadAssets(
        chainKey: EvmChainRegistry.hskMainnetKey,
        walletAddress: '0xabc',
        showLoading: false,
      );

      await Future<void>.delayed(Duration.zero);
      expect(repository.callCount, 1);

      repository.completeSuccess();
      await Future.wait(<Future<void>>[firstLoad, secondLoad]);

      final DexAssetsState state = container.read(dexAssetsNotifierProvider);
      expect(state.status, DexAssetsStatus.success);
      expect(repository.callCount, 1);
    },
  );
}

final class _FakeRepository implements DexAssetRepository {
  _FakeRepository.success()
    : _result = Success<List<DexAsset>>(<DexAsset>[
        DexAsset(
          id: 'btc',
          symbol: 'BTC',
          name: 'Bitcoin',
          priceUsd: Decimal.parse('65000'),
          balance: Decimal.one,
          balanceBaseUnits: '100000000',
        ),
      ]);

  _FakeRepository.failure()
    : _result = const Failure<List<DexAsset>>(DexFailure('network down'));

  final Result<List<DexAsset>> _result;

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    return _result;
  }
}

final class _PendingRepository implements DexAssetRepository {
  final Completer<Result<List<DexAsset>>> _completer =
      Completer<Result<List<DexAsset>>>();

  int callCount = 0;

  void completeSuccess() {
    _completer.complete(
      Success<List<DexAsset>>(<DexAsset>[
        DexAsset(
          id: 'hsk',
          symbol: 'HSK',
          name: 'HashKey',
          priceUsd: Decimal.one,
          balance: Decimal.one,
          balanceBaseUnits: '1000000000000000000',
        ),
      ]),
    );
  }

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) {
    callCount += 1;
    return _completer.future;
  }
}
