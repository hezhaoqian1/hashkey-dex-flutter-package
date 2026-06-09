import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/asset_model.dart';

part 'dex_assets_state.freezed.dart';

enum DexAssetsStatus { idle, loading, success, failure }

@freezed
abstract class DexAssetsState with _$DexAssetsState {
  const factory DexAssetsState({
    required DexAssetsStatus status,
    @Default(<DexAsset>[]) List<DexAsset> assets,
    String? message,
  }) = _DexAssetsState;

  const DexAssetsState._();

  factory DexAssetsState.idle() {
    return const DexAssetsState(status: DexAssetsStatus.idle);
  }

  factory DexAssetsState.loading() {
    return const DexAssetsState(status: DexAssetsStatus.loading);
  }

  factory DexAssetsState.success({required List<DexAsset> assets}) {
    return DexAssetsState(status: DexAssetsStatus.success, assets: assets);
  }

  factory DexAssetsState.failure({required String message}) {
    return DexAssetsState(status: DexAssetsStatus.failure, message: message);
  }
}
