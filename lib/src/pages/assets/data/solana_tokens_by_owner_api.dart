import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'solana_owned_token_dto.dart';

part 'solana_tokens_by_owner_api.freezed.dart';

/// Read model for `/api/v1/token/by-owner` holdings.
@freezed
abstract class SolanaOwnedToken with _$SolanaOwnedToken {
  const factory SolanaOwnedToken({
    required String? tokenAddress,
    required String symbol,
    required String name,
    required int decimals,
    required Decimal amount,
    required bool isNative,
    String? oracleAddress,
    String? tokenIcon,
  }) = _SolanaOwnedToken;
}

abstract interface class SolanaOwnedTokenSource {
  Future<Result<List<SolanaOwnedToken>>> fetchTokensByOwner(String owner);
}

/// API client for Solana token holdings.
final class SolanaTokensByOwnerApi implements SolanaOwnedTokenSource {
  SolanaTokensByOwnerApi({Dio? client}) : _client = client ?? http;

  static const String _path = '/v1/dex_service/api/v1/token/by-owner';

  final Dio _client;

  @override
  Future<Result<List<SolanaOwnedToken>>> fetchTokensByOwner(
    String owner,
  ) async {
    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _path,
        data: <String, dynamic>{
          'chain': 'solana',
          'owner': owner,
          'include_zero_balances': false,
        },
      );

      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final dynamic holdings = data['holdings'];
      if (holdings is! List<dynamic>) {
        return const Failure<List<SolanaOwnedToken>>(
          DexFailure('Invalid token holdings response payload.'),
        );
      }
      final List<SolanaOwnedToken> tokens = holdings
          .whereType<Map<String, dynamic>>()
          .map(SolanaOwnedTokenDto.fromJson)
          .map((SolanaOwnedTokenDto dto) => dto.toModel())
          .whereType<SolanaOwnedToken>()
          .toList(growable: false);
      return Success<List<SolanaOwnedToken>>(tokens);
    } on DioException catch (error) {
      return Failure<List<SolanaOwnedToken>>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<List<SolanaOwnedToken>>(
        DexFailure(
          'Failed to fetch Solana assets.',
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

    return error.message ?? 'Failed to fetch Solana assets.';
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
