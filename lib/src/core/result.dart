import 'package:freezed_annotation/freezed_annotation.dart';

part 'result.freezed.dart';

@freezed
sealed class Result<T> with _$Result<T> {
  const Result._();

  const factory Result.success(T value) = Success<T>;
  const factory Result.failure(DexFailure failure) = Failure<T>;

  R when<R>({
    required R Function(T value) success,
    required R Function(DexFailure failure) failure,
  }) {
    return switch (this) {
      Success<T>(:final T value) => success(value),
      Failure<T>(failure: final DexFailure failureValue) => failure(
        failureValue,
      ),
    };
  }

  Result<R> map<R>(R Function(T value) transform) {
    return switch (this) {
      Success<T>(:final T value) => Success<R>(transform(value)),
      Failure<T>(failure: final DexFailure failureValue) => Failure<R>(
        failureValue,
      ),
    };
  }

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Failure<T>;
}

@freezed
abstract class DexFailure with _$DexFailure {
  const factory DexFailure(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) = _DexFailure;
}
