import 'package:dio/dio.dart';

import '../../../core/http/dex_service_error_mapper.dart';
import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';

const String _defaultKytProviderKey = 'slowmist';

abstract interface class DexDappTransactionRiskGuard {
  Future<Result<void>> checkAddresses({
    required String chain,
    required Iterable<String> addresses,
  });
}

final class ApiDexDappTransactionRiskGuard
    implements DexDappTransactionRiskGuard {
  ApiDexDappTransactionRiskGuard({
    Dio? client,
    String providerKey = _defaultKytProviderKey,
  }) : _client = client ?? http,
       _providerKey = providerKey;

  static const String _path = '/v1/dex_service/api/v1/kyt/batch';
  static const Set<String> _blockedRiskLevels = <String>{'high', 'severe'};

  final Dio _client;
  final String _providerKey;

  @override
  Future<Result<void>> checkAddresses({
    required String chain,
    required Iterable<String> addresses,
  }) async {
    final String normalizedChain = chain.trim().toLowerCase();
    final List<String> normalizedAddresses = _normalizeAddresses(addresses);
    if (normalizedAddresses.isEmpty) {
      return const Success<void>(null);
    }
    if (normalizedChain.isEmpty || _providerKey.trim().isEmpty) {
      return const Failure<void>(
        DexFailure('Invalid KYT transaction risk request.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _path,
        data: <String, dynamic>{
          'providerKey': _providerKey.trim().toLowerCase(),
          'chain': normalizedChain,
          'addresses': normalizedAddresses,
        },
      );
      final List<dynamic> items = _readItems(response.data);
      if (items.length != normalizedAddresses.length) {
        return const Failure<void>(
          DexFailure('Invalid KYT transaction risk response.'),
        );
      }

      for (final Object? item in items) {
        final Map<String, dynamic> risk = _asMap(item);
        final String riskLevel = _readString(
          risk['riskLevel'] ?? risk['risk_level'],
        ).toLowerCase();
        if (_blockedRiskLevels.contains(riskLevel)) {
          return Failure<void>(_blockedFailure(risk));
        }
      }

      return const Success<void>(null);
    } on DioException catch (error) {
      return Failure<void>(
        DexFailure(
          _readMessage(error, fallback: 'Failed to verify transaction risk.'),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<void>(
        DexFailure(
          'Failed to verify transaction risk.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  static List<String> _normalizeAddresses(Iterable<String> addresses) {
    final Set<String> seen = <String>{};
    final List<String> normalized = <String>[];
    for (final String address in addresses) {
      final String value = address.trim();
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

  static List<dynamic> _readItems(dynamic value) {
    final Map<String, dynamic> payload = _asMap(value);
    final Map<String, dynamic> data = _asMap(payload['data']);
    final Object? source = data.isEmpty ? payload['items'] : data['items'];
    if (source is List<dynamic>) {
      return source;
    }
    if (source is List) {
      return List<dynamic>.from(source);
    }
    return const <dynamic>[];
  }

  static DexFailure _blockedFailure(Map<String, dynamic> risk) {
    final String message =
        dexServiceFallbackMessageForCode(dexServiceKytGuardBlockedCode) ??
        'This address did not pass the security risk check. Transfers are not supported.';
    return DexFailure(
      message,
      error: HttpError(
        message: message,
        code: dexServiceKytGuardBlockedCode,
        data: risk,
      ),
    );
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

  static String _readString(Object? value) {
    if (value is String) {
      return value.trim();
    }
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  static String? _readNullableString(dynamic value) {
    if (value is! String) {
      return null;
    }
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
