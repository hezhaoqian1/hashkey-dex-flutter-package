import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'evm_asset_api_chain.dart';
import 'evm_owned_token_dto.dart';

part 'evm_tokens_by_owner_api.freezed.dart';

@freezed
abstract class EvmOwnedToken with _$EvmOwnedToken {
  const factory EvmOwnedToken({
    required String? tokenAddress,
    required String symbol,
    required String name,
    required int decimals,
    required Decimal amount,
    required bool isNative,
    String? oracleAddress,
    String? tokenIcon,
    Decimal? priceUsd,
    Decimal? valueUsd,
    String? source,
  }) = _EvmOwnedToken;
}

abstract interface class EvmOwnedTokenSource {
  Future<Result<List<EvmOwnedToken>>> fetchTokensByOwner({
    required String chainKey,
    required String owner,
  });
}

final class EvmTokensByOwnerApi implements EvmOwnedTokenSource {
  EvmTokensByOwnerApi({Dio? client}) : _client = client ?? http;

  static const String _path = '/v1/dex_service/api/v1/token/by-owner';

  final Dio _client;

  @override
  Future<Result<List<EvmOwnedToken>>> fetchTokensByOwner({
    required String chainKey,
    required String owner,
  }) async {
    final String normalizedChain = normalizeEvmAssetApiChain(chainKey);
    final String normalizedOwner = owner.trim();
    if (normalizedChain.isEmpty || normalizedOwner.isEmpty) {
      return const Failure<List<EvmOwnedToken>>(
        DexFailure('Invalid token holdings request payload.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _path,
        data: <String, dynamic>{
          'chain': normalizedChain,
          'owner': normalizedOwner,
          'include_zero_balances': false,
        },
      );

      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final dynamic holdings = data['holdings'];
      if (holdings is! List<dynamic>) {
        return const Failure<List<EvmOwnedToken>>(
          DexFailure('Invalid token holdings response payload.'),
        );
      }

      final List<EvmOwnedToken> tokens = holdings
          .whereType<Map<String, dynamic>>()
          .map(EvmOwnedTokenDto.fromJson)
          .map((EvmOwnedTokenDto dto) => dto.toModel())
          .toList(growable: false);
      return Success<List<EvmOwnedToken>>(tokens);
    } on DioException catch (error) {
      return Failure<List<EvmOwnedToken>>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<List<EvmOwnedToken>>(
        DexFailure(
          'Failed to fetch EVM assets.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  static String _readMessage(DioException error) {
    final Object? source = error.error;
    if (source is HttpError && source.message.trim().isNotEmpty) {
      return source.message;
    }

    final Map<String, dynamic> payload = _asMap(error.response?.data);
    final String? text = _readNullableString(
      payload['returnDesc'] ??
          payload['message'] ??
          payload['msg'] ??
          payload['error'],
    );
    if (text != null) {
      return text;
    }

    return error.message ?? 'Failed to fetch EVM assets.';
  }

  static Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return <String, dynamic>{};
  }

  static String? _readNullableString(dynamic value) {
    if (value is! String) {
      return null;
    }
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }
}
