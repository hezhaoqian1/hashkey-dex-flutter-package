/// Chain keys used by wallet asset loading.
final class DexAssetChainKeys {
  const DexAssetChainKeys._();

  static const String hskMainnet = 'hsk-mainnet';
  static const String ethereumMainnet = 'ethereum-mainnet';
  static const String solanaMainnet = 'solana-mainnet';

  static bool isSolana(String chainKey) {
    return chainKey.trim().toLowerCase() == solanaMainnet;
  }
}
