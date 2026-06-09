import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/dapp_model.dart';

part 'dapp_search_state.freezed.dart';

enum DexDappSearchStatus { idle, loading, success, failure }

@freezed
abstract class DexDappSearchState with _$DexDappSearchState {
  const factory DexDappSearchState({
    required DexDappSearchStatus status,
    @Default('') String query,
    @Default(<DexDapp>[]) List<DexDapp> dapps,
    @Default(<DexDapp>[]) List<DexDapp> filteredDapps,
    String? message,
  }) = _DexDappSearchState;

  const DexDappSearchState._();

  factory DexDappSearchState.idle() {
    return const DexDappSearchState(status: DexDappSearchStatus.idle);
  }
}
