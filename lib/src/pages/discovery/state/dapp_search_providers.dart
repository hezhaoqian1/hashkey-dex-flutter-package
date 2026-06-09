import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/dex_logger.dart';
import '../../../core/result.dart';
import '../data/api_dapp_repository.dart';
import '../data/dapp_chain_filter.dart';
import '../data/dapp_link_access_guard.dart';
import '../data/dapp_model.dart';
import '../data/dapp_repository.dart';
import 'dapp_search_state.dart';

final Provider<DexDappRepository> dexDappRepositoryProvider =
    Provider<DexDappRepository>((Ref ref) {
      return ApiDexDappRepository();
    });

final Provider<DexDappLinkAccessGuard> dexDappLinkAccessGuardProvider =
    Provider<DexDappLinkAccessGuard>((Ref ref) {
      return ApiDexDappLinkAccessGuard();
    });

final NotifierProvider<DexDappSearchNotifier, DexDappSearchState>
dexDappSearchNotifierProvider =
    NotifierProvider<DexDappSearchNotifier, DexDappSearchState>(
      DexDappSearchNotifier.new,
    );

final class DexDappSearchNotifier extends Notifier<DexDappSearchState> {
  @override
  DexDappSearchState build() {
    return DexDappSearchState.idle();
  }

  Future<void> loadDapps({String? query}) async {
    final String resolvedQuery = query ?? state.query;
    state = state.copyWith(
      status: DexDappSearchStatus.loading,
      query: resolvedQuery,
      message: null,
    );

    final Result<List<DexDapp>> result = await ref
        .read(dexDappRepositoryProvider)
        .fetchDapps(query: resolvedQuery);

    state = result.when(
      success: (List<DexDapp> dapps) {
        final List<DexDapp> hskDapps = DappChainFilter.hskOnly(dapps);
        final List<DexDapp> filtered = _applyQuery(hskDapps, resolvedQuery);
        DexLogger.logger('dapp').fine('Loaded ${hskDapps.length} dapps');
        return state.copyWith(
          status: DexDappSearchStatus.success,
          query: resolvedQuery,
          dapps: hskDapps,
          filteredDapps: filtered,
          message: null,
        );
      },
      failure: (DexFailure failure) {
        DexLogger.logger(
          'dapp',
        ).warning('Failed to load dapps', failure.error, failure.stackTrace);
        return state.copyWith(
          status: DexDappSearchStatus.failure,
          message: failure.message,
          dapps: const <DexDapp>[],
          filteredDapps: const <DexDapp>[],
        );
      },
    );
  }

  void updateQuery(String query) {
    final List<DexDapp> filtered = _applyQuery(state.dapps, query);
    state = state.copyWith(
      query: query,
      filteredDapps: filtered,
      message: null,
      status: state.status == DexDappSearchStatus.idle
          ? DexDappSearchStatus.success
          : state.status,
    );
  }

  List<DexDapp> _applyQuery(List<DexDapp> source, String query) {
    final String keyword = query.trim().toLowerCase();
    if (keyword.isEmpty) {
      return List<DexDapp>.unmodifiable(source);
    }
    return List<DexDapp>.unmodifiable(
      source.where((DexDapp dapp) {
        return dapp.name.toLowerCase().contains(keyword) ||
            dapp.category.toLowerCase().contains(keyword) ||
            dapp.description.toLowerCase().contains(keyword) ||
            dapp.url.toLowerCase().contains(keyword);
      }),
    );
  }
}
