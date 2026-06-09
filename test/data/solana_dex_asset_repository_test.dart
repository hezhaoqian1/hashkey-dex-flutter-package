import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/assets/data/asset_model.dart';
import 'package:dex/src/pages/assets/data/solana_dex_asset_repository.dart';

void main() {
  test('SolanaDexAssetRepository returns no assets while unsupported', () async {
    final SolanaDexAssetRepository repository = SolanaDexAssetRepository();

    final Result<List<DexAsset>> result = await repository.fetchAssets(
      chainKey: DexAssetChainKeys.solanaMainnet,
      walletAddress: 'HAgk14JpMQLgt6rVgv7cBQFJWFto5Dqxi472uT3DKpqk',
    );

    expect(result, isA<Success<List<DexAsset>>>());
    expect((result as Success<List<DexAsset>>).value, isEmpty);
  });
}
