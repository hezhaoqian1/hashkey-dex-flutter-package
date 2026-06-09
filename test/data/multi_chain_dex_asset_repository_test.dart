import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/asset_model.dart';
import 'package:dex/src/pages/assets/data/asset_repository.dart';
import 'package:dex/src/pages/assets/data/multi_chain_dex_asset_repository.dart';

void main() {
  test('MultiChainDexAssetRepository ignores solana chain requests', () async {
    final _FakeDisposableRepository evmRepository = _FakeDisposableRepository(
      result: const Success<List<DexAsset>>(<DexAsset>[]),
    );
    final MultiChainDexAssetRepository repository =
        MultiChainDexAssetRepository(evmRepository: evmRepository);

    final Result<List<DexAsset>> result = await repository.fetchAssets(
      chainKey: DexAssetChainKeys.solanaMainnet,
      walletAddress: 'wallet-sol',
    );

    expect(result, isA<Success<List<DexAsset>>>());
    expect((result as Success<List<DexAsset>>).value, isEmpty);
    expect(evmRepository.calls, isEmpty);
  });

  test('MultiChainDexAssetRepository routes EVM chain requests', () async {
    final _FakeDisposableRepository evmRepository = _FakeDisposableRepository(
      result: const Success<List<DexAsset>>(<DexAsset>[]),
    );
    final MultiChainDexAssetRepository repository =
        MultiChainDexAssetRepository(evmRepository: evmRepository);

    await repository.fetchAssets(
      chainKey: DexAssetChainKeys.hskMainnet,
      walletAddress: 'wallet-evm',
    );

    expect(evmRepository.calls, hasLength(1));
    expect(evmRepository.calls.first.chainKey, DexAssetChainKeys.hskMainnet);
    expect(evmRepository.calls.first.walletAddress, 'wallet-evm');
  });

  test('MultiChainDexAssetRepository disposes nested repositories', () async {
    final _FakeDisposableRepository evmRepository = _FakeDisposableRepository(
      result: const Success<List<DexAsset>>(<DexAsset>[]),
    );
    final MultiChainDexAssetRepository repository =
        MultiChainDexAssetRepository(evmRepository: evmRepository);

    await repository.dispose();

    expect(evmRepository.disposeCalls, 1);
  });
}

final class _FakeDisposableRepository
    implements DexAssetRepository, DisposableDexAssetRepository {
  _FakeDisposableRepository({required this.result});

  final Result<List<DexAsset>> result;
  final List<_RepositoryCall> calls = <_RepositoryCall>[];
  int disposeCalls = 0;

  @override
  Future<Result<List<DexAsset>>> fetchAssets({
    required String chainKey,
    String? walletAddress,
  }) async {
    calls.add(
      _RepositoryCall(chainKey: chainKey, walletAddress: walletAddress),
    );
    return result;
  }

  @override
  Future<void> dispose() async {
    disposeCalls += 1;
  }
}

final class _RepositoryCall {
  const _RepositoryCall({required this.chainKey, required this.walletAddress});

  final String chainKey;
  final String? walletAddress;
}
