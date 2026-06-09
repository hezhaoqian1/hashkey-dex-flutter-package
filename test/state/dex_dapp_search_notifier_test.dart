import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/discovery/data/dapp_model.dart';
import 'package:dex/src/pages/discovery/data/dapp_repository.dart';
import 'package:dex/src/pages/discovery/state/dapp_search_providers.dart';
import 'package:dex/src/pages/discovery/state/dapp_search_state.dart';

void main() {
  test('DexDappSearchNotifier loads and filters dapps', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        dexDappRepositoryProvider.overrideWithValue(_FakeDappRepository()),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexDappSearchNotifierProvider.notifier).loadDapps();

    DexDappSearchState state = container.read(dexDappSearchNotifierProvider);
    expect(state.status, DexDappSearchStatus.success);
    expect(state.filteredDapps.length, 2);

    container.read(dexDappSearchNotifierProvider.notifier).updateQuery('交易');

    state = container.read(dexDappSearchNotifierProvider);
    expect(state.filteredDapps.length, 1);
    expect(state.filteredDapps.first.name, '交易代理');
  });

  test('DexDappSearchNotifier handles repository failure', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        dexDappRepositoryProvider.overrideWithValue(
          _FakeDappRepository(fail: true),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(dexDappSearchNotifierProvider.notifier).loadDapps();

    final DexDappSearchState state = container.read(
      dexDappSearchNotifierProvider,
    );
    expect(state.status, DexDappSearchStatus.failure);
    expect(state.message, 'dapp down');
  });

  test('DexDappSearchNotifier forwards query to repository load', () async {
    final _FakeDappRepository repository = _FakeDappRepository();
    final ProviderContainer container = ProviderContainer(
      overrides: [dexDappRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);

    await container
        .read(dexDappSearchNotifierProvider.notifier)
        .loadDapps(query: 'agent');

    final DexDappSearchState state = container.read(
      dexDappSearchNotifierProvider,
    );
    expect(repository.lastQuery, 'agent');
    expect(state.query, 'agent');
    expect(state.status, DexDappSearchStatus.success);
  });
}

final class _FakeDappRepository implements DexDappRepository {
  _FakeDappRepository({this.fail = false});

  final bool fail;
  String lastQuery = '';

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    lastQuery = query;
    if (fail) {
      return const Failure<List<DexDapp>>(DexFailure('dapp down'));
    }
    return const Success<List<DexDapp>>(<DexDapp>[
      DexDapp(
        id: '1',
        name: 'AI 新闻',
        category: 'News',
        description: 'AI news assistant',
        url: 'https://chatgpt.com',
      ),
      DexDapp(
        id: '2',
        name: '交易代理',
        category: 'Trading',
        description: 'Trading helper',
        url: 'https://www.coingecko.com',
      ),
    ]);
  }
}
