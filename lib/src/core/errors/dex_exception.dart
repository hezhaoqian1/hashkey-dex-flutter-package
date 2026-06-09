import 'package:freezed_annotation/freezed_annotation.dart';

part 'dex_exception.freezed.dart';

@freezed
abstract class DexException with _$DexException implements Exception {
  const DexException._();

  const factory DexException(
    String message, {
    Object? cause,
    StackTrace? stackTrace,
  }) = _DexException;

  @override
  String toString() => 'DexException: $message';
}
