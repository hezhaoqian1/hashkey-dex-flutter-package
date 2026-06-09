import 'package:dio/dio.dart';
import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'evm_asset_api_chain.dart';
import 'evm_token_info_dto.dart';

part 'evm_token_info_api.freezed.dart';

@freezed
abstract class EvmTokenInfo with _$EvmTokenInfo {
  const factory EvmTokenInfo({
    required String tokenAddress,
    required String symbol,
    required String name,
    required int decimals,
    String? oracleAddress,
    String? tokenIcon,
  }) = _EvmTokenInfo;
}

abstract interface class EvmTokenInfoSource {
  Future<Result<EvmTokenInfo>> fetchTokenInfo({
    required String chainKey,
    required String tokenAddress,
  });
}

abstract interface class EvmTokenInfoBatchSource {
  Future<Result<Map<String, EvmTokenInfo>>> fetchTokenInfos({
    required String chainKey,
    required List<String> tokenAddresses,
  });
}

abstract interface class EvmMarketDataSource {
  Future<Result<Map<String, Decimal>>> fetchPrices({
    required String chainKey,
    required List<String> tokenAddresses,
  });
}

/// API client for EVM token metadata.
final class EvmTokenInfoApi
    implements
        EvmTokenInfoSource,
        EvmTokenInfoBatchSource,
        EvmMarketDataSource {
  EvmTokenInfoApi({Dio? client}) : _client = client ?? http;

  static const String _tokenInfoPath = '/v1/dex_service/api/v1/token/info';
  static const String _tokenInfoBatchPath =
      '/v1/dex_service/api/v1/token/info/batch';
  static const String _marketBatchPath =
      '/v1/dex_service/api/v1/third-party/market-data/batch';

  final Dio _client;

  @override
  Future<Result<EvmTokenInfo>> fetchTokenInfo({
    required String chainKey,
    required String tokenAddress,
  }) async {
    final String normalizedChain = normalizeEvmAssetApiChain(chainKey);
    final String normalizedAddress = tokenAddress.trim();
    if (normalizedChain.isEmpty || normalizedAddress.isEmpty) {
      return const Failure<EvmTokenInfo>(
        DexFailure('Invalid token info request payload.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _tokenInfoPath,
        data: <String, dynamic>{
          'chain': normalizedChain,
          'token_address': normalizedAddress,
        },
      );

      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final Map<String, dynamic> info = _asMap(data['info']);
      if (info.isEmpty) {
        return const Failure<EvmTokenInfo>(
          DexFailure('Invalid token info response payload.'),
        );
      }
      final EvmTokenInfo? tokenInfo = EvmTokenInfoDto.fromJson(
        info,
      ).toModel(fallbackTokenAddress: normalizedAddress);
      if (tokenInfo == null) {
        return const Failure<EvmTokenInfo>(
          DexFailure('Invalid token info response payload.'),
        );
      }
      return Success<EvmTokenInfo>(tokenInfo);
    } on DioException catch (error) {
      return Failure<EvmTokenInfo>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<EvmTokenInfo>(
        DexFailure(
          'Failed to fetch token info.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<Map<String, EvmTokenInfo>>> fetchTokenInfos({
    required String chainKey,
    required List<String> tokenAddresses,
  }) async {
    final String normalizedChain = normalizeEvmAssetApiChain(chainKey);
    final List<String> normalizedAddresses = _normalizeTokenAddresses(
      tokenAddresses,
    );
    if (normalizedChain.isEmpty) {
      return const Failure<Map<String, EvmTokenInfo>>(
        DexFailure('Invalid token info request payload.'),
      );
    }
    if (normalizedAddresses.isEmpty) {
      return const Success<Map<String, EvmTokenInfo>>(<String, EvmTokenInfo>{});
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _tokenInfoBatchPath,
        data: <String, dynamic>{
          'chain': normalizedChain,
          'token_addresses': normalizedAddresses,
        },
      );

      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final dynamic items = data['items'];
      if (items is! List<dynamic>) {
        return const Failure<Map<String, EvmTokenInfo>>(
          DexFailure('Invalid token info batch response payload.'),
        );
      }

      final Map<String, EvmTokenInfo> infosByAddress = <String, EvmTokenInfo>{};
      for (final Map<String, dynamic> item
          in items.whereType<Map<String, dynamic>>()) {
        final EvmTokenInfo? tokenInfo = EvmTokenInfoBatchItemDto.fromJson(
          item,
        ).toModel();
        if (tokenInfo == null) {
          continue;
        }
        infosByAddress[tokenInfo.tokenAddress.trim().toLowerCase()] = tokenInfo;
      }

      return Success<Map<String, EvmTokenInfo>>(
        Map<String, EvmTokenInfo>.unmodifiable(infosByAddress),
      );
    } on DioException catch (error) {
      return Failure<Map<String, EvmTokenInfo>>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<Map<String, EvmTokenInfo>>(
        DexFailure(
          'Failed to fetch token infos.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<Map<String, Decimal>>> fetchPrices({
    required String chainKey,
    required List<String> tokenAddresses,
  }) async {
    final String normalizedChain = normalizeEvmAssetApiChain(chainKey);
    final List<String> normalizedAddresses = _normalizeTokenAddresses(
      tokenAddresses,
    );
    if (normalizedChain.isEmpty) {
      return const Failure<Map<String, Decimal>>(
        DexFailure('Invalid market data request payload.'),
      );
    }
    if (normalizedAddresses.isEmpty) {
      return const Success<Map<String, Decimal>>(<String, Decimal>{});
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _marketBatchPath,
        data: <String, dynamic>{
          'chain': normalizedChain,
          'addresses': normalizedAddresses,
        },
      );

      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final dynamic points = data['points'];
      if (points is! List<dynamic>) {
        return const Failure<Map<String, Decimal>>(
          DexFailure('Invalid market data response payload.'),
        );
      }

      final Map<String, Decimal> pricesByAddress = <String, Decimal>{};
      for (final Map<String, dynamic> point
          in points.whereType<Map<String, dynamic>>()) {
        final MapEntry<String, Decimal>? entry = EvmMarketDataPointDto.fromJson(
          point,
        ).toEntry();
        if (entry == null) {
          continue;
        }
        pricesByAddress[entry.key.trim().toLowerCase()] = entry.value;
      }

      return Success<Map<String, Decimal>>(
        Map<String, Decimal>.unmodifiable(pricesByAddress),
      );
    } on DioException catch (error) {
      return Failure<Map<String, Decimal>>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<Map<String, Decimal>>(
        DexFailure(
          'Failed to fetch market data.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  static List<String> _normalizeTokenAddresses(List<String> tokenAddresses) {
    final Set<String> seen = <String>{};
    final List<String> normalized = <String>[];
    for (final String tokenAddress in tokenAddresses) {
      final String value = tokenAddress.trim();
      if (value.isEmpty) {
        continue;
      }
      final String key = value.toLowerCase();
      if (seen.add(key)) {
        normalized.add(value);
      }
    }
    return List<String>.unmodifiable(normalized);
  }

  static String _readMessage(DioException error) {
    final Object? source = error.error;
    if (source is HttpError && source.message.trim().isNotEmpty) {
      return source.message;
    }

    final Map<String, dynamic> payload = _asMap(error.response?.data);
    final String? message = _readNullableString(
      payload['returnDesc'] ??
          payload['message'] ??
          payload['msg'] ??
          payload['error'],
    );
    if (message != null) {
      return message;
    }

    return error.message ?? 'Failed to fetch token info.';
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
    final String normalized = value.trim();
    if (normalized.isEmpty) {
      return null;
    }
    return normalized;
  }
}
