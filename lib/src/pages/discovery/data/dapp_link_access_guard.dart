import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'dapp_blacklist_check_dto.dart';

part 'dapp_link_access_guard.freezed.dart';

@freezed
abstract class DexDappLinkAccessDecision with _$DexDappLinkAccessDecision {
  const factory DexDappLinkAccessDecision({
    required bool isBlacklisted,
    @Default('') String matchedDomain,
    @Default('') String matchedName,
    @Default('') String reason,
  }) = _DexDappLinkAccessDecision;

  const DexDappLinkAccessDecision._();

  factory DexDappLinkAccessDecision.allowed() {
    return const DexDappLinkAccessDecision(isBlacklisted: false);
  }

  factory DexDappLinkAccessDecision.blocked({
    String matchedDomain = '',
    String matchedName = '',
    String reason = '',
  }) {
    return DexDappLinkAccessDecision(
      isBlacklisted: true,
      matchedDomain: matchedDomain,
      matchedName: matchedName,
      reason: reason,
    );
  }
  bool get isAllowed => !isBlacklisted;
}

abstract interface class DexDappLinkAccessGuard {
  Future<Result<DexDappLinkAccessDecision>> checkDomain(String domain);
}

/// Verifies manual DApp URL input against the backend blacklist service.
final class ApiDexDappLinkAccessGuard implements DexDappLinkAccessGuard {
  ApiDexDappLinkAccessGuard({Dio? client}) : _client = client ?? http;

  static const String _path = '/v1/misc-service/dapps/blacklist/check';

  final Dio _client;

  @override
  Future<Result<DexDappLinkAccessDecision>> checkDomain(String domain) async {
    final String normalizedDomain = domain.trim().toLowerCase();
    if (normalizedDomain.isEmpty) {
      return const Failure<DexDappLinkAccessDecision>(
        DexFailure('Invalid dapp domain payload.'),
      );
    }

    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _path,
        data: <String, dynamic>{'domain': normalizedDomain},
      );

      final Map<String, dynamic> payload = _asMap(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final DappBlacklistCheckDto dto;
      try {
        dto = DappBlacklistCheckDto.fromJson(data);
      } catch (_) {
        return const Failure<DexDappLinkAccessDecision>(
          DexFailure('Invalid dapp blacklist response payload.'),
        );
      }
      if (dto.isBlacklisted == null) {
        return const Failure<DexDappLinkAccessDecision>(
          DexFailure('Invalid dapp blacklist response payload.'),
        );
      }

      return Success<DexDappLinkAccessDecision>(
        DexDappLinkAccessDecision(
          isBlacklisted: dto.isBlacklisted!,
          matchedDomain: dto.matchedDomain,
          matchedName: dto.matchedName,
          reason: dto.reason,
        ),
      );
    } on DioException catch (error) {
      return Failure<DexDappLinkAccessDecision>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<DexDappLinkAccessDecision>(
        DexFailure(
          'Failed to verify dapp link.',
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
    final String? message = _readNullableString(
      payload['returnDesc'] ??
          payload['message'] ??
          payload['msg'] ??
          payload['error'],
    );
    if (message != null) {
      return message;
    }
    return error.message ?? 'Failed to verify dapp link.';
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
    return normalized.isEmpty ? null : normalized;
  }
}
