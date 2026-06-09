import 'package:dio/dio.dart';

import '../../../core/env/dex_environment.dart';
import '../../../core/http/http_client.dart';
import '../../../core/http/http_error.dart';
import '../../../core/result.dart';
import 'account_signer.dart';
import 'login_response.dart';
import 'login_with_signature_request.dart';
import 'refresh_token_request.dart';

final class AccountApi {
  AccountApi({Dio? client}) : _client = client ?? http;

  final Dio _client;
  static const String _loginPath = '/v1/account/auth/login';
  static String get _refreshPath => DexEnvironment.current.refreshPath;

  Future<Result<LoginResponse>> loginWithSignature(
    LoginWithSignatureRequest request,
  ) {
    return _sendLogin(request);
  }

  Future<Result<LoginResponse>> registerWithSignature(
    LoginWithSignatureRequest request,
  ) {
    return _sendLogin(request);
  }

  Future<Result<LoginResponse>> refreshToken(RefreshTokenRequest request) {
    return _sendRefresh(request);
  }

  Future<Result<LoginResponse>> loginWithMnemonic(
    String mnemonic, {
    int? timestampMs,
  }) async {
    final LoginWithSignatureRequest request =
        await AccountSigner.signWithMnemonic(
          mnemonic,
          timestampMs: timestampMs,
        );
    return loginWithSignature(request);
  }

  Future<Result<LoginResponse>> registerWithMnemonic(
    String mnemonic, {
    int? timestampMs,
    String? registerId,
  }) async {
    final LoginWithSignatureRequest request =
        await AccountSigner.signWithMnemonic(
          mnemonic,
          timestampMs: timestampMs,
          registerId: registerId,
        );
    return registerWithSignature(request);
  }

  Future<Result<LoginResponse>> loginOrRegisterWithMnemonic(
    String mnemonic, {
    int? timestampMs,
    String? registerId,
  }) async {
    final Result<LoginResponse> loginResult = await loginWithMnemonic(
      mnemonic,
      timestampMs: timestampMs,
    );
    if (loginResult.isSuccess) {
      return loginResult;
    }
    return registerWithMnemonic(
      mnemonic,
      timestampMs: timestampMs,
      registerId: registerId,
    );
  }

  Future<Result<LoginResponse>> _sendLogin(
    LoginWithSignatureRequest request,
  ) async {
    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _loginPath,
        data: request.toJson(),
      );

      final String? failureMessage = _readBusinessFailure(response.data);
      if (failureMessage != null) {
        return Failure<LoginResponse>(DexFailure(failureMessage));
      }

      final Map<String, dynamic> payload = _readPayload(response.data);
      if (!_hasSessionTokens(payload)) {
        return const Failure<LoginResponse>(
          DexFailure('Login response missing session tokens.'),
        );
      }
      return Success<LoginResponse>(LoginResponse.fromJson(payload));
    } on DioException catch (error) {
      final String message = _readMessage(error);
      return Failure<LoginResponse>(
        DexFailure(message, error: error, stackTrace: error.stackTrace),
      );
    } catch (error, stackTrace) {
      return Failure<LoginResponse>(
        DexFailure('Login failed', error: error, stackTrace: stackTrace),
      );
    }
  }

  Future<Result<LoginResponse>> _sendRefresh(
    RefreshTokenRequest request,
  ) async {
    try {
      final Response<dynamic> response = await _client.post<dynamic>(
        _refreshPath,
        data: request.toJson(),
      );

      final String? failureMessage = _readBusinessFailure(response.data);
      if (failureMessage != null) {
        return Failure<LoginResponse>(DexFailure(failureMessage));
      }

      final Map<String, dynamic> payload = _readPayload(response.data);
      if (!_hasSessionTokens(payload)) {
        return const Failure<LoginResponse>(
          DexFailure('Refresh response missing session tokens.'),
        );
      }
      return Success<LoginResponse>(LoginResponse.fromJson(payload));
    } on DioException catch (error) {
      final String message = _readMessage(error);
      return Failure<LoginResponse>(
        DexFailure(message, error: error, stackTrace: error.stackTrace),
      );
    } catch (error, stackTrace) {
      return Failure<LoginResponse>(
        DexFailure(
          'Refresh token failed',
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Map<String, dynamic> _readPayload(dynamic data) {
    if (data is Map<String, dynamic>) {
      final dynamic inner = data['data'];
      if (inner is Map<String, dynamic>) {
        return inner;
      }
      return data;
    }
    return <String, dynamic>{};
  }

  bool _hasSessionTokens(Map<String, dynamic> payload) {
    final String? accessToken = _readNullableString(
      payload['access_token'] ?? payload['accessToken'],
    );
    final String? refreshToken = _readNullableString(
      payload['refresh_token'] ?? payload['refreshToken'],
    );
    return accessToken != null && refreshToken != null;
  }

  String? _readBusinessFailure(dynamic data) {
    final String? message = _readMessageFromData(data);
    if (message == null) {
      return null;
    }

    final Map<String, dynamic> payload = _readPayload(data);
    return _hasSessionTokens(payload) ? null : message;
  }

  String _readMessage(DioException error) {
    final String? responseMessage = _readMessageFromData(error.response?.data);
    if (responseMessage != null) {
      return responseMessage;
    }

    final Object? err = error.error;
    if (err is HttpError) {
      return err.message;
    }
    return error.message ?? 'Login failed';
  }

  String? _readMessageFromData(dynamic data) {
    if (data is Map<String, dynamic>) {
      final dynamic status = data['status'];
      if (status is Map<String, dynamic>) {
        final dynamic message = status['message'];
        if (message is String && message.trim().isNotEmpty) {
          return message;
        }
      }

      final dynamic message =
          data['returnDesc'] ?? data['message'] ?? data['msg'] ?? data['error'];
      if (message is String && message.trim().isNotEmpty) {
        return message;
      }
    }

    if (data is String && data.trim().isNotEmpty) {
      return data;
    }

    return null;
  }

  String? _readNullableString(dynamic value) {
    if (value is! String) {
      return null;
    }
    final String normalized = value.trim();
    return normalized.isEmpty ? null : normalized;
  }
}
