import 'dart:collection';

import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'solana_token_market_dto.dart';

part 'solana_token_market_api.freezed.dart';

@freezed
abstract class SolanaTokenInfo with _$SolanaTokenInfo {
  const factory SolanaTokenInfo({
    required String tokenAddress,
    required String symbol,
    required String name,
    required int decimals,
    String? oracleAddress,
    String? tokenIcon,
  }) = _SolanaTokenInfo;
}

abstract interface class SolanaTokenInfoSource {
  Future<Result<SolanaTokenInfo>> fetchTokenInfo(String tokenAddress);
}

abstract interface class SolanaTokenInfoBatchSource {
  Future<Result<Map<String, SolanaTokenInfo>>> fetchTokenInfos(
    List<String> tokenAddresses,
  );
}

abstract interface class SolanaMarketDataSource {
  Future<Result<Map<String, Decimal>>> fetchPrices(List<String> tokenAddresses);
}

/// API client for token metadata and market data on Solana.
final class SolanaTokenMarketApi
    implements
        SolanaTokenInfoSource,
        SolanaTokenInfoBatchSource,
        SolanaMarketDataSource {
  SolanaTokenMarketApi({Dio? client}) : _client = client ?? http;

  static const String _tokenInfoPath = '/v1/dex_service/api/v1/token/info';
  static const String _tokenInfoBatchPath =
      '/v1/dex_service/api/v1/token/info/batch';
  static const String _marketBatchPath =
      '/v1/dex_service/api/v1/third-party/market-data/batch';

  final Dio _client;

  @override
  Future<Result<SolanaTokenInfo>> fetchTokenInfo(String tokenAddress) async {
    final String normalizedAddress = tokenAddress.trim();
    if (normalizedAddress.isEmpty) {
      return const Failure<SolanaTokenInfo>(
        DexFailure('Invalid token address.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _tokenInfoPath,
        data: <String, dynamic>{
          'chain': 'solana',
          'token_address': normalizedAddress,
        },
      );
      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final Map<String, dynamic> info = _asMap(data['info']);
      if (info.isEmpty) {
        return const Failure<SolanaTokenInfo>(
          DexFailure('Invalid token info response payload.'),
        );
      }
      final SolanaTokenInfo? tokenInfo = SolanaTokenInfoDto.fromJson(
        info,
      ).toModel(fallbackTokenAddress: normalizedAddress);
      if (tokenInfo == null) {
        return const Failure<SolanaTokenInfo>(
          DexFailure('Invalid token info response payload.'),
        );
      }
      return Success<SolanaTokenInfo>(tokenInfo);
    } on DioException catch (error) {
      return Failure<SolanaTokenInfo>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to fetch token info.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<SolanaTokenInfo>(
        DexFailure(
          'Failed to fetch token info.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<Map<String, SolanaTokenInfo>>> fetchTokenInfos(
    List<String> tokenAddresses,
  ) async {
    final LinkedHashSet<String> deduped = LinkedHashSet<String>.from(
      tokenAddresses.map((String value) => value.trim()).where((String value) {
        return value.isNotEmpty;
      }),
    );
    if (deduped.isEmpty) {
      return const Success<Map<String, SolanaTokenInfo>>(
        <String, SolanaTokenInfo>{},
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _tokenInfoBatchPath,
        data: <String, dynamic>{
          'chain': 'solana',
          'token_addresses': deduped.toList(growable: false),
        },
      );
      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final dynamic items = data['items'];
      if (items is! List<dynamic>) {
        return const Failure<Map<String, SolanaTokenInfo>>(
          DexFailure('Invalid token info batch response payload.'),
        );
      }

      final Map<String, SolanaTokenInfo> infosByAddress =
          <String, SolanaTokenInfo>{};
      for (final Map<String, dynamic> item
          in items.whereType<Map<String, dynamic>>()) {
        final SolanaTokenInfo? tokenInfo = SolanaTokenInfoBatchItemDto.fromJson(
          item,
        ).toModel();
        if (tokenInfo == null) {
          continue;
        }
        infosByAddress[tokenInfo.tokenAddress] = tokenInfo;
      }

      return Success<Map<String, SolanaTokenInfo>>(
        Map<String, SolanaTokenInfo>.unmodifiable(infosByAddress),
      );
    } on DioException catch (error) {
      return Failure<Map<String, SolanaTokenInfo>>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to fetch token infos.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<Map<String, SolanaTokenInfo>>(
        DexFailure(
          'Failed to fetch token infos.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<Result<Map<String, Decimal>>> fetchPrices(
    List<String> tokenAddresses,
  ) async {
    final LinkedHashSet<String> deduped = LinkedHashSet<String>.from(
      tokenAddresses.map((String value) => value.trim()).where((String value) {
        return value.isNotEmpty;
      }),
    );
    if (deduped.isEmpty) {
      return const Success<Map<String, Decimal>>(<String, Decimal>{});
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _marketBatchPath,
        data: <String, dynamic>{
          'chain': 'solana',
          'addresses': deduped.toList(growable: false),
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

      final Map<String, Decimal> prices = <String, Decimal>{};
      for (final Map<String, dynamic> point
          in points.whereType<Map<String, dynamic>>()) {
        final MapEntry<String, Decimal>? priceEntry =
            SolanaMarketDataPointDto.fromJson(point).toEntry();
        if (priceEntry == null) {
          continue;
        }
        prices[priceEntry.key] = priceEntry.value;
      }

      return Success<Map<String, Decimal>>(
        Map<String, Decimal>.unmodifiable(prices),
      );
    } on DioException catch (error) {
      return Failure<Map<String, Decimal>>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to fetch market data.'),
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

  static String _readMessage(DioException error, {required String fallback}) {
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

    return error.message ?? fallback;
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
