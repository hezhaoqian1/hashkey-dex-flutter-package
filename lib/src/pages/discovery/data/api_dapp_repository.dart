import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'dapp_chain_filter.dart';
import 'dapp_model.dart';
import 'misc_dapp_dto.dart';
import 'dapp_repository.dart';

/// Loads DApp catalog entries from the backend misc-service.
final class ApiDexDappRepository implements DexDappRepository {
  ApiDexDappRepository({Dio? client}) : _client = client ?? http;

  static const String _path = '/v1/misc-service/dapps/list';

  final Dio _client;

  @override
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''}) async {
    try {
      final Response<dynamic> response = await _client.get<dynamic>(
        _path,
        options: Options(responseType: ResponseType.plain),
      );

      final Map<String, dynamic> payload = _decodePayload(response.data);
      final Map<String, dynamic> data = _asMap(payload['data']);
      final dynamic rawDapps = data['dapps'];
      if (rawDapps is! List) {
        return const Failure<List<DexDapp>>(
          DexFailure('Invalid dapp response payload.'),
        );
      }

      final List<DexDapp> dapps = rawDapps
          .whereType<Map<String, dynamic>>()
          .map(MiscDappDto.fromJson)
          .map(_mapDapp)
          .whereType<DexDapp>()
          .toList(growable: false);
      return Success<List<DexDapp>>(DappChainFilter.hskOnly(dapps));
    } on DioException catch (error) {
      return Failure<List<DexDapp>>(
        DexFailure(
          _readMessage(error),
          error: error,
          stackTrace: error.stackTrace,
        ),
      );
    } catch (error, stackTrace) {
      return Failure<List<DexDapp>>(
        DexFailure(
          'Failed to load dapps.',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  static DexDapp? _mapDapp(MiscDappDto dto) {
    final String name = dto.name;
    final String url = dto.url;
    if (name.isEmpty || url.isEmpty) {
      return null;
    }

    return DexDapp(
      id: _buildId(name: name, url: url),
      name: name,
      url: url,
      category: '',
      description: dto.description,
      iconUrl: dto.iconUrl,
    );
  }

  static String _buildId({required String name, required String url}) {
    final Uri? uri = Uri.tryParse(url.trim());
    final String base = uri != null && uri.host.trim().isNotEmpty
        ? '${uri.host}${uri.path}'
        : name;
    final String normalized = base
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    if (normalized.isEmpty) {
      return 'dapp_${name.toLowerCase()}';
    }
    return 'dapp_$normalized';
  }

  static String _readMessage(DioException error) {
    final Object? source = error.error;
    if (source is HttpError && source.message.trim().isNotEmpty) {
      return source.message;
    }

    final dynamic data = error.response?.data;
    final Map<String, dynamic> payload = _decodePayload(data);
    final String dataText = _responseDataAsText(data);
    if (_isRegionRestrictedPayload(payload) ||
        _isRegionRestrictedText(dataText)) {
      return _readNullableString(payload['message']) ??
          _readStringFieldFromText(dataText, 'message') ??
          'This service is unavailable in your region.';
    }

    final String? message = _readNullableString(
      payload['returnDesc'] ??
          payload['message'] ??
          payload['msg'] ??
          payload['error'],
    );
    if (message != null) {
      return message;
    }

    final String? textMessage = _readStringFieldFromText(dataText, 'message');
    if (textMessage != null) {
      return textMessage;
    }

    return error.message ?? 'Failed to load dapps.';
  }

  static Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return <String, dynamic>{};
  }

  static Map<String, dynamic> _decodePayload(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is String) {
      try {
        final dynamic decoded = jsonDecode(value);
        return _asMap(decoded);
      } catch (_) {
        return <String, dynamic>{};
      }
    }
    return <String, dynamic>{};
  }

  static String _responseDataAsText(dynamic value) {
    if (value is String) {
      return value;
    }
    if (value is Map) {
      return value.toString();
    }
    return '';
  }

  static bool _isRegionRestrictedPayload(Map<String, dynamic> payload) {
    final String code =
        _readNullableString(payload['code'])?.toLowerCase() ?? '';
    final String reason =
        _readNullableString(payload['reason'])?.toLowerCase() ?? '';
    return code == 'region_blocked' || reason == 'geo_restricted';
  }

  static bool _isRegionRestrictedText(String text) {
    final String normalized = text.toLowerCase();
    return normalized.contains('region_blocked') ||
        normalized.contains('geo_restricted');
  }

  static String? _readStringFieldFromText(String text, String key) {
    final RegExp pattern = RegExp(
      '"${RegExp.escape(key)}"\\s*:\\s*"([^"]*)"',
      caseSensitive: false,
    );
    final String? value = pattern.firstMatch(text)?.group(1)?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  static String? _readNullableString(dynamic value) {
    if (value is! String) {
      return null;
    }
    final String normalized = value.trim();
    return normalized.isEmpty ? null : normalized;
  }
}
