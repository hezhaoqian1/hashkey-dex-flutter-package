import '../../../core/chain/evm/evm_chain.dart';

String normalizeEvmAssetApiChain(String chainKey) {
  final String normalized = chainKey.trim().toLowerCase();
  if (normalized.isEmpty) {
    return '';
  }
  if (normalized == EvmChainRegistry.hskMainnetKey) {
    return 'hashkey';
  }
  const String mainnetSuffix = '-mainnet';
  if (normalized.endsWith(mainnetSuffix)) {
    return normalized.substring(0, normalized.length - mainnetSuffix.length);
  }
  return normalized;
}
