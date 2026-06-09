import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'http_utils.freezed.dart';

@freezed
abstract class TokenPair with _$TokenPair {
  const factory TokenPair({
    required String accessToken,
    required String refreshToken,
  }) = _TokenPair;
}

TokenPair? defaultTokenParser(dynamic data) {
  final Map<String, dynamic> payload = _decodeJsonMap(data);
  if (payload.isEmpty) {
    return null;
  }

  final dynamic inner = payload['data'] is Map<String, dynamic>
      ? payload['data'] as Map<String, dynamic>
      : payload;
  if (inner is Map<String, dynamic>) {
    final String? accessToken =
        inner['accessToken'] as String? ?? inner['access_token'] as String?;
    final String? refreshToken =
        inner['refreshToken'] as String? ?? inner['refresh_token'] as String?;
    if (accessToken != null && refreshToken != null) {
      return TokenPair(accessToken: accessToken, refreshToken: refreshToken);
    }
  }
  return null;
}

int? readReturnCode(dynamic data, String key) {
  final Map<String, dynamic> payload = _decodeJsonMap(data);
  if (payload.isEmpty) {
    return null;
  }

  final int? topLevel = _readInt(payload[key]) ?? _readInt(payload['code']);
  if (topLevel != null) {
    return topLevel;
  }

  final dynamic status = payload['status'];
  if (status is Map<String, dynamic>) {
    return _readInt(status[key]) ?? _readInt(status['code']);
  }
  return null;
}

String? readReturnMessage(dynamic data, String key) {
  final Map<String, dynamic> payload = _decodeJsonMap(data);
  if (payload.isEmpty) {
    return null;
  }

  final String? topLevel =
      _readString(payload[key]) ??
      _readString(payload['message']) ??
      _readString(payload['msg']) ??
      _readString(payload['error']);
  if (topLevel != null) {
    return topLevel;
  }

  final dynamic status = payload['status'];
  if (status is Map<String, dynamic>) {
    return _readString(status[key]) ?? _readString(status['message']);
  }
  return null;
}

Map<String, dynamic> _decodeJsonMap(dynamic data) {
  if (data is Map<String, dynamic>) {
    return data;
  }
  if (data is String) {
    try {
      final dynamic decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
    } on FormatException {
      return <String, dynamic>{};
    }
  }
  if (data is Map) {
    return Map<String, dynamic>.from(data);
  }
  return <String, dynamic>{};
}

int? _readInt(dynamic value) {
  if (value is int) {
    return value;
  }
  if (value is String) {
    return int.tryParse(value);
  }
  return null;
}

String? _readString(dynamic value) {
  if (value is! String) {
    return null;
  }
  final String normalized = value.trim();
  return normalized.isEmpty ? null : normalized;
}

String sha256Fingerprint(List<int> bytes) {
  return sha256.convert(bytes).toString().toLowerCase();
}

String encodeJson(dynamic data) {
  try {
    return jsonEncode(data);
  } catch (_) {
    return data.toString();
  }
}
