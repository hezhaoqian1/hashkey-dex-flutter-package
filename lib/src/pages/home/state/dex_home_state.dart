import 'package:freezed_annotation/freezed_annotation.dart';

part 'dex_home_state.freezed.dart';

enum DexHomeStatus { checking, authenticating, walletMissing, ready, failure }

enum DexHomeFailureKey {
  localWalletCheckFailed,
  walletAuthFailedRetry,
  networkRestrictedSwitchNetworkRetry,
}

@freezed
abstract class DexHomeState with _$DexHomeState {
  const factory DexHomeState({
    required DexHomeStatus status,
    String? message,
    DexHomeFailureKey? failureKey,
    String? evmAddress,
    String? solanaAddress,
  }) = _DexHomeState;

  const DexHomeState._();

  factory DexHomeState.checking() {
    return const DexHomeState(status: DexHomeStatus.checking);
  }

  factory DexHomeState.authenticating() {
    return const DexHomeState(status: DexHomeStatus.authenticating);
  }

  factory DexHomeState.walletMissing() {
    return const DexHomeState(status: DexHomeStatus.walletMissing);
  }

  factory DexHomeState.ready({String? evmAddress, String? solanaAddress}) {
    return DexHomeState(
      status: DexHomeStatus.ready,
      evmAddress: evmAddress,
      solanaAddress: solanaAddress,
    );
  }

  factory DexHomeState.failure(String message) {
    return DexHomeState(status: DexHomeStatus.failure, message: message);
  }

  factory DexHomeState.failureByKey(DexHomeFailureKey failureKey) {
    return DexHomeState(status: DexHomeStatus.failure, failureKey: failureKey);
  }

  String? get walletAddress => evmAddress;
}
