import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import '../../assets/data/evm_asset_api_chain.dart';
import 'evm_swap_dto.dart';

part 'evm_swap_api.freezed.dart';

const String _hashkeyAggregator = 'AGGREGATOR_HASHKEY';

@freezed
abstract class EvmSwapQuoteRequest with _$EvmSwapQuoteRequest {
  const factory EvmSwapQuoteRequest({
    required String chainKey,
    required String wallet,
    required String inputMint,
    required String outputMint,
    required String amount,
    required int slippageBps,
    @Default(true) bool onlyDirectRoutes,
  }) = _EvmSwapQuoteRequest;
}

@freezed
abstract class EvmSwapBuildRequest with _$EvmSwapBuildRequest {
  const factory EvmSwapBuildRequest({
    required String chainKey,
    required String userPublicKey,
    required Map<String, dynamic> aggregatorPayload,
    required Map<String, dynamic> chainSpecific,
  }) = _EvmSwapBuildRequest;
}

@freezed
abstract class EvmSwapSubmitRequest with _$EvmSwapSubmitRequest {
  const factory EvmSwapSubmitRequest({
    required String chainKey,
    required String signedTransaction,
    String? txHash,
    @Default(<String, dynamic>{}) Map<String, dynamic> chainSpecific,
  }) = _EvmSwapSubmitRequest;
}

@freezed
abstract class EvmSwapQuoteSummary with _$EvmSwapQuoteSummary {
  const factory EvmSwapQuoteSummary({
    required String inAmount,
    required String outAmount,
    required int slippageBps,
    String? priceImpactPct,
    String? platformFeeBps,
    String? priorityFeeLamports,
    DateTime? expiresAt,
  }) = _EvmSwapQuoteSummary;
}

@freezed
abstract class EvmSwapQuote with _$EvmSwapQuote {
  const factory EvmSwapQuote({
    required String chainId,
    required String aggregator,
    required EvmSwapQuoteSummary quote,
    required Map<String, dynamic> aggregatorPayload,
    required Map<String, dynamic> chainSpecific,
  }) = _EvmSwapQuote;
}

@freezed
abstract class EvmSwapPayload with _$EvmSwapPayload {
  const factory EvmSwapPayload({
    required String to,
    required String data,
    required String value,
    String? fromAddress,
    String? spender,
    String? gasLimit,
    String? gasPriceWei,
    String? unsignedTx,
    String? unsignedTxEncoding,
    String? nonce,
    String? txType,
    String? chainId,
    @Default(<String, dynamic>{}) Map<String, dynamic> rawPayload,
  }) = _EvmSwapPayload;
}

@freezed
abstract class EvmSwapBuildResult with _$EvmSwapBuildResult {
  const factory EvmSwapBuildResult({
    required String chainId,
    required String aggregator,
    required EvmSwapPayload evmPayload,
    required Map<String, dynamic> aggregatorPayload,
    required Map<String, dynamic> chainSpecific,
  }) = _EvmSwapBuildResult;
}

enum EvmSwapTransactionStatus {
  unspecified,
  pending,
  broadcasted,
  success,
  failed,
  timeout,
}

@freezed
abstract class EvmSwapSubmitResult with _$EvmSwapSubmitResult {
  const factory EvmSwapSubmitResult({
    required String txHash,
    required String chainId,
    required EvmSwapTransactionStatus status,
    DateTime? submittedAt,
    @Default(<String, dynamic>{}) Map<String, dynamic> chainSpecific,
  }) = _EvmSwapSubmitResult;
}

abstract interface class EvmSwapQuoteSource {
  Future<Result<EvmSwapQuote>> fetchQuote(EvmSwapQuoteRequest request);
}

abstract interface class EvmSwapBuildSource {
  Future<Result<EvmSwapBuildResult>> buildSwapTransaction(
    EvmSwapBuildRequest request,
  );
}

abstract interface class EvmSwapSubmitSource {
  Future<Result<EvmSwapSubmitResult>> submitSwap(EvmSwapSubmitRequest request);
}

final class EvmSwapApi
    implements EvmSwapQuoteSource, EvmSwapBuildSource, EvmSwapSubmitSource {
  EvmSwapApi({Dio? client}) : _client = client ?? http;

  static const String _quotePath = '/v1/dex_service/api/v1/quotes';
  static const String _buildPath = '/v1/dex_service/api/v1/swaps.build';
  static const String _submitPath = '/v1/dex_service/api/v1/swaps';

  final Dio _client;

  @override
  Future<Result<EvmSwapQuote>> fetchQuote(EvmSwapQuoteRequest request) async {
    final String chainId = normalizeEvmAssetApiChain(request.chainKey);
    final String wallet = request.wallet.trim();
    final String inputMint = request.inputMint.trim();
    final String outputMint = request.outputMint.trim();
    final String amount = request.amount.trim();
    if (chainId.isEmpty ||
        wallet.isEmpty ||
        inputMint.isEmpty ||
        outputMint.isEmpty ||
        amount.isEmpty ||
        request.slippageBps < 0) {
      return const Failure<EvmSwapQuote>(
        DexFailure('Invalid swap quote request payload.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _quotePath,
        data: EvmSwapQuoteRequestDto(
          aggregator: _hashkeyAggregator,
          chainId: chainId,
          userContext: EvmSwapUserContextDto(wallet: wallet),
          quoteRequest: EvmSwapQuotePayloadDto(
            inputMint: inputMint,
            outputMint: outputMint,
            amount: amount,
            slippageBps: request.slippageBps,
            onlyDirectRoutes: request.onlyDirectRoutes,
          ),
        ).toJson(),
      );
      final DexFailure? businessFailure = _readBusinessFailure(
        response.data,
        fallback: 'Failed to fetch swap quote.',
      );
      if (businessFailure != null) {
        return Failure<EvmSwapQuote>(businessFailure);
      }

      final EvmSwapQuote? quote = EvmSwapQuoteResponseDto.fromJson(
        _readData(response.data),
      ).toModel();
      if (quote == null) {
        return const Failure<EvmSwapQuote>(
          DexFailure('Invalid swap quote response payload.'),
        );
      }
      return Success<EvmSwapQuote>(quote);
    } on DioException catch (error) {
      return Failure<EvmSwapQuote>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to fetch swap quote.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<EvmSwapQuote>(
        DexFailure(
          'Failed to fetch swap quote.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<EvmSwapBuildResult>> buildSwapTransaction(
    EvmSwapBuildRequest request,
  ) async {
    final String chainId = normalizeEvmAssetApiChain(request.chainKey);
    final String userPublicKey = request.userPublicKey.trim();
    if (chainId.isEmpty ||
        userPublicKey.isEmpty ||
        request.aggregatorPayload.isEmpty ||
        request.chainSpecific.isEmpty) {
      return const Failure<EvmSwapBuildResult>(
        DexFailure('Invalid swap build request payload.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _buildPath,
        data: EvmSwapBuildRequestDto(
          aggregator: _hashkeyAggregator,
          chainId: chainId,
          aggregatorPayload: request.aggregatorPayload,
          userPublicKey: userPublicKey,
          chainSpecific: request.chainSpecific,
          sourceAddress: userPublicKey,
        ).toJson(),
      );
      final DexFailure? businessFailure = _readBusinessFailure(
        response.data,
        fallback: 'Failed to build swap transaction.',
      );
      if (businessFailure != null) {
        return Failure<EvmSwapBuildResult>(businessFailure);
      }

      final EvmSwapBuildResult? build = EvmSwapBuildResponseDto.fromJson(
        _readData(response.data),
      ).toModel();
      if (build == null) {
        return const Failure<EvmSwapBuildResult>(
          DexFailure('Invalid swap build response payload.'),
        );
      }
      return Success<EvmSwapBuildResult>(build);
    } on DioException catch (error) {
      return Failure<EvmSwapBuildResult>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to build swap transaction.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<EvmSwapBuildResult>(
        DexFailure(
          'Failed to build swap transaction.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<EvmSwapSubmitResult>> submitSwap(
    EvmSwapSubmitRequest request,
  ) async {
    final String chainId = normalizeEvmAssetApiChain(request.chainKey);
    final String signedTransaction = request.signedTransaction.trim();
    final String? txHash = _normalizeNullable(request.txHash);
    if (chainId.isEmpty || signedTransaction.isEmpty) {
      return const Failure<EvmSwapSubmitResult>(
        DexFailure('Invalid swap submit request payload.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _submitPath,
        data: EvmSwapSubmitRequestDto(
          chainId: chainId,
          signedTransaction: signedTransaction,
          txHash: txHash,
          chainSpecific: request.chainSpecific,
        ).toJson(),
      );
      final DexFailure? businessFailure = _readBusinessFailure(
        response.data,
        fallback: 'Failed to submit swap transaction.',
      );
      if (businessFailure != null) {
        return Failure<EvmSwapSubmitResult>(businessFailure);
      }

      final EvmSwapSubmitResult? submission = EvmSwapSubmitResponseDto.fromJson(
        _readData(response.data),
      ).toModel();
      if (submission == null) {
        return const Failure<EvmSwapSubmitResult>(
          DexFailure('Invalid swap submit response payload.'),
        );
      }
      return Success<EvmSwapSubmitResult>(submission);
    } on DioException catch (error) {
      return Failure<EvmSwapSubmitResult>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to submit swap transaction.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<EvmSwapSubmitResult>(
        DexFailure(
          'Failed to submit swap transaction.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  static Map<String, dynamic> _readData(dynamic value) {
    final Map<String, dynamic> payload = _asMap(value);
    final Map<String, dynamic> data = _asMap(payload['data']);
    return data.isEmpty ? payload : data;
  }

  static DexFailure? _readBusinessFailure(
    dynamic value, {
    required String fallback,
  }) {
    final Map<String, dynamic> payload = _asMap(value);
    final int? returnCode = _readNullableInt(payload['returnCode']);
    if (returnCode != null && returnCode != 0 && returnCode != 200) {
      return DexFailure(_readPayloadMessage(payload) ?? fallback);
    }

    final Map<String, dynamic> status = _asMap(payload['status']);
    final int? statusCode = _readNullableInt(status['code']);
    if (statusCode != null && statusCode != 0) {
      return DexFailure(_readPayloadMessage(status) ?? fallback);
    }
    return null;
  }

  static String _readMessage(DioException error, {required String fallback}) {
    final Object? source = error.error;
    if (source is HttpError && source.message.trim().isNotEmpty) {
      return source.message;
    }

    final Map<String, dynamic> payload = _asMap(error.response?.data);
    return _readPayloadMessage(payload) ?? error.message ?? fallback;
  }

  static String? _readPayloadMessage(Map<String, dynamic> payload) {
    final Map<String, dynamic> status = _asMap(payload['status']);
    return _readNullableString(
          payload['returnDesc'] ??
              payload['message'] ??
              payload['msg'] ??
              payload['error'],
        ) ??
        _readNullableString(status['message']);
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

  static int? _readNullableInt(dynamic value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value.trim());
    }
    return null;
  }

  static String? _readNullableString(dynamic value) {
    if (value is! String) {
      return null;
    }
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String? _normalizeNullable(String? value) {
    final String? trimmed = _readNullableString(value);
    return trimmed?.isEmpty ?? true ? null : trimmed;
  }
}
