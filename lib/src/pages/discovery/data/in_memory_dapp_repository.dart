import '../../../core/env/dex_environment.dart';
import '../../../core/result.dart';
import 'dapp_chain_filter.dart';
import 'dapp_model.dart';
import 'dapp_repository.dart';

final class InMemoryDexDappRepository implements DexDappRepository {
  InMemoryDexDappRepository({List<DexDapp>? dapps})
    : _seedDapps = dapps == null ? null : List.unmodifiable(dapps);

  final List<DexDapp>? _seedDapps;

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    final List<DexDapp> source = _seedDapps ?? _buildDefaultDapps();
    final String keyword = query.trim().toLowerCase();
    final List<DexDapp> filtered = keyword.isEmpty
        ? source
        : source
              .where((DexDapp dapp) {
                return dapp.name.toLowerCase().contains(keyword) ||
                    dapp.category.toLowerCase().contains(keyword) ||
                    dapp.description.toLowerCase().contains(keyword) ||
                    dapp.url.toLowerCase().contains(keyword);
              })
              .toList(growable: false);
    return Success<List<DexDapp>>(DappChainFilter.hskOnly(filtered));
  }
}

List<DexDapp> _buildDefaultDapps() {
  return <DexDapp>[
    DexDapp(
      id: 'dapp_hskswap',
      name: 'HSKSwap',
      url: _defaultHskSwapUrl(),
      category: 'Dex',
      description: 'HashKey Chain swap interface.',
      iconUrl: 'assets/svgs/hskswap.svg',
    ),
  ];
}

String _defaultHskSwapUrl() {
  return DexEnvironment.current.type == DexEnvironmentType.qa
      ? 'https://hskswap-qa.hashkeychain.net/'
      : 'https://app.hskswap.com/';
}
