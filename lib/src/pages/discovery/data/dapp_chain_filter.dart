import 'dapp_model.dart';

final class DappChainFilter {
  const DappChainFilter._();

  static List<DexDapp> hskOnly(List<DexDapp> dapps) {
    return List<DexDapp>.unmodifiable(
      dapps.where((DexDapp dapp) => !_isSolanaDapp(dapp)),
    );
  }

  static bool _isSolanaDapp(DexDapp dapp) {
    final String haystack =
        '${dapp.id} ${dapp.name} ${dapp.url} '
                '${dapp.category} ${dapp.description}'
            .toLowerCase();
    return _solanaKeywords.any(haystack.contains);
  }

  static bool isBlockedHost(String host) {
    final String normalized = host.trim().toLowerCase();
    if (normalized.isEmpty) {
      return false;
    }
    return _solanaHostKeywords.any(normalized.contains);
  }

  static const List<String> _solanaKeywords = <String>[
    'solana',
    'solscan',
    'jup.ag',
    'jupiter',
    'raydium',
  ];

  static const List<String> _solanaHostKeywords = <String>[
    'solana',
    'solscan',
    'jup.ag',
    'jupiter',
    'raydium',
  ];
}
