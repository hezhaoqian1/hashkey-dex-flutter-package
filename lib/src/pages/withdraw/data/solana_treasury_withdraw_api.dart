import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/dex_service_error_mapper.dart';
import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';

part 'solana_treasury_withdraw_api.freezed.dart';
part 'solana_treasury_withdraw_api.g.dart';

TreasuryWithdrawalStatus _readWithdrawalStatus(Object? value) {
  return switch (value) {
    1 ||
    '1' ||
    'WITHDRAWAL_STATUS_AWAITING_SIGNATURE' ||
    'awaiting_signature' ||
    'awaitingSignature' => TreasuryWithdrawalStatus.awaitingSignature,
    2 ||
    '2' ||
    'WITHDRAWAL_STATUS_SUBMITTED' ||
    'submitted' => TreasuryWithdrawalStatus.submitted,
    _ => TreasuryWithdrawalStatus.unspecified,
  };
}

String? _readSubmittedAt(Object? value) {
  if (value is String) {
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  final Map<String, dynamic> payload = TreasuryWithdrawApi._asMap(value);
  if (payload.isEmpty) {
    return null;
  }

  final int? seconds = _readNullableInt(payload['seconds']);
  if (seconds == null) {
    return null;
  }
  final int nanos = _readNullableInt(payload['nanos']) ?? 0;
  final int milliseconds = (nanos / 1000000).floor();
  return DateTime.fromMillisecondsSinceEpoch(
    (seconds * Duration.millisecondsPerSecond) + milliseconds,
    isUtc: true,
  ).toIso8601String();
}

Object? _writeSubmittedAt(String? value) => value;

int? _readNullableInt(Object? value) {
  return switch (value) {
    int number => number,
    String text => int.tryParse(text.trim()),
    _ => null,
  };
}

/// Withdrawal lifecycle status returned by the treasury API.
enum TreasuryWithdrawalStatus { unspecified, awaitingSignature, submitted }

/// Build result consumed by the withdrawal service.
final class TreasuryBuildResult {
  const TreasuryBuildResult({
    required this.transferId,
    required this.status,
    required this.unsignedTransaction,
    required this.chain,
    required this.unsignedTransactionEncoding,
    this.buildMetadata,
  });

  final String transferId;
  final TreasuryWithdrawalStatus status;
  final String unsignedTransaction;
  final String chain;
  final String unsignedTransactionEncoding;
  final Map<String, dynamic>? buildMetadata;
}

/// Submit result consumed by the withdrawal service.
final class TreasurySubmitResult {
  const TreasurySubmitResult({
    required this.transferId,
    required this.status,
    required this.chainTxHash,
    required this.chain,
    this.submittedAt,
  });

  final String transferId;
  final TreasuryWithdrawalStatus status;
  final String chainTxHash;
  final String chain;
  final String? submittedAt;
}

/// Request payload for the treasury build step.
///
/// [amount] uses the token display unit string accepted by the backend, such
/// as `1.25` for `1.25 SOL`.
@freezed
abstract class TreasuryBuildWithdrawalRequest
    with _$TreasuryBuildWithdrawalRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory TreasuryBuildWithdrawalRequest({
    required String chain,
    required String sourceAddress,
    required String destinationAddress,
    required String tokenAddress,
    required String amount,
    @Default(<String, dynamic>{}) Map<String, dynamic> chainSpecific,
  }) = _TreasuryBuildWithdrawalRequest;

  factory TreasuryBuildWithdrawalRequest.fromJson(Map<String, dynamic> json) =>
      _$TreasuryBuildWithdrawalRequestFromJson(json);
}

/// Response payload for the treasury build step.
@freezed
abstract class TreasuryBuildWithdrawal with _$TreasuryBuildWithdrawal {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory TreasuryBuildWithdrawal({
    required String transferId,
    @JsonKey(fromJson: _readWithdrawalStatus)
    required TreasuryWithdrawalStatus status,
    required String unsignedTransaction,
    required String chain,
    required String unsignedTransactionEncoding,
    Map<String, dynamic>? buildMetadata,
  }) = _TreasuryBuildWithdrawal;

  factory TreasuryBuildWithdrawal.fromJson(Map<String, dynamic> json) =>
      _$TreasuryBuildWithdrawalFromJson(json);
}

/// Request payload for the treasury submit step.
@freezed
abstract class TreasurySubmitWithdrawalRequest
    with _$TreasurySubmitWithdrawalRequest {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory TreasurySubmitWithdrawalRequest({
    required String transferId,
    required String signedTransaction,
    required String signedTransactionEncoding,
    @Default(<String, dynamic>{}) Map<String, dynamic> chainSpecific,
  }) = _TreasurySubmitWithdrawalRequest;

  factory TreasurySubmitWithdrawalRequest.fromJson(Map<String, dynamic> json) =>
      _$TreasurySubmitWithdrawalRequestFromJson(json);
}

/// Response payload for the treasury submit step.
@freezed
abstract class TreasurySubmitWithdrawal with _$TreasurySubmitWithdrawal {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory TreasurySubmitWithdrawal({
    required String transferId,
    @JsonKey(fromJson: _readWithdrawalStatus)
    required TreasuryWithdrawalStatus status,
    required String chainTxHash,
    required String chain,
    @JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt)
    String? submittedAt,
  }) = _TreasurySubmitWithdrawal;

  factory TreasurySubmitWithdrawal.fromJson(Map<String, dynamic> json) =>
      _$TreasurySubmitWithdrawalFromJson(json);
}

/// Data source for treasury build and submit requests.
abstract interface class TreasuryWithdrawSource {
  Future<Result<TreasuryBuildResult>> buildWithdrawal(
    TreasuryBuildWithdrawalRequest request,
  );

  Future<Result<TreasurySubmitResult>> submitWithdrawal(
    TreasurySubmitWithdrawalRequest request,
  );
}

/// Treasury-backed API client for chain withdrawals.
final class TreasuryWithdrawApi implements TreasuryWithdrawSource {
  TreasuryWithdrawApi({Dio? client}) : _client = client ?? http;

  static const String _buildPath = '/v1/dex_service/custody/withdrawals/build';
  static const String _submitPath =
      '/v1/dex_service/custody/withdrawals/submit';

  final Dio _client;

  @override
  Future<Result<TreasuryBuildResult>> buildWithdrawal(
    TreasuryBuildWithdrawalRequest request,
  ) async {
    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _buildPath,
        data: request.toJson(),
      );
      final Map<String, dynamic> data = _readData(response.data);
      final TreasuryBuildWithdrawal build = TreasuryBuildWithdrawal.fromJson(
        data,
      );
      if (build.transferId.trim().isEmpty ||
          build.unsignedTransaction.trim().isEmpty) {
        return const Failure<TreasuryBuildResult>(
          DexFailure('Invalid treasury build response payload.'),
        );
      }
      return Success<TreasuryBuildResult>(
        TreasuryBuildResult(
          transferId: build.transferId,
          status: build.status,
          unsignedTransaction: build.unsignedTransaction,
          chain: build.chain,
          unsignedTransactionEncoding: build.unsignedTransactionEncoding,
          buildMetadata: build.buildMetadata,
        ),
      );
    } on DioException catch (error) {
      return Failure<TreasuryBuildResult>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to build withdrawal.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<TreasuryBuildResult>(
        DexFailure(
          'Failed to build withdrawal.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<TreasurySubmitResult>> submitWithdrawal(
    TreasurySubmitWithdrawalRequest request,
  ) async {
    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _submitPath,
        data: request.toJson(),
      );
      final Map<String, dynamic> data = _readData(response.data);
      final TreasurySubmitWithdrawal submission =
          TreasurySubmitWithdrawal.fromJson(data);
      if (submission.transferId.trim().isEmpty ||
          submission.chainTxHash.trim().isEmpty) {
        return const Failure<TreasurySubmitResult>(
          DexFailure('Invalid treasury submit response payload.'),
        );
      }
      return Success<TreasurySubmitResult>(
        TreasurySubmitResult(
          transferId: submission.transferId,
          status: submission.status,
          chainTxHash: submission.chainTxHash,
          chain: submission.chain,
          submittedAt: submission.submittedAt,
        ),
      );
    } on DioException catch (error) {
      return Failure<TreasurySubmitResult>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to submit withdrawal.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<TreasurySubmitResult>(
        DexFailure(
          'Failed to submit withdrawal.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  static Map<String, dynamic> _readData(dynamic value) {
    final Map<String, dynamic> payload = _asMap(value);
    return _asMap(payload['data']);
  }

  static String _readMessage(DioException error, {required String fallback}) {
    final Object? source = error.error;
    if (source is HttpError) {
      final String? userMessage = dexServiceFallbackMessageForCode(source.code);
      if (userMessage != null) {
        return userMessage;
      }
      if (source.message.trim().isNotEmpty) {
        return source.message;
      }
    }

    final Map<String, dynamic> payload = _asMap(error.response?.data);
    final String? text = _readNullableString(
      payload['returnDesc'] ??
          payload['message'] ??
          payload['msg'] ??
          payload['error'],
    );
    return text ?? error.message ?? fallback;
  }

  static Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map<Object?, Object?>) {
      return value.map((Object? key, Object? item) => MapEntry('$key', item));
    }
    return <String, dynamic>{};
  }

  static String? _readNullableString(dynamic value) {
    if (value is! String) {
      return null;
    }
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
