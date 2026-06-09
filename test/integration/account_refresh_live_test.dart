import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';

import 'package:dex/src/core/chain/crypto/mnemonic.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/account/data/account_api.dart';
import 'package:dex/src/pages/account/data/account_signer.dart';
import 'package:dex/src/pages/account/data/login_response.dart';
import 'package:dex/src/pages/account/data/login_with_signature_request.dart';
import 'package:dex/src/pages/account/data/refresh_token_request.dart';

void main() {
  final bool runLive = Platform.environment['DEX_RUN_LIVE'] == '1';

  setUpAll(() {
    Logger.root.level = Level.INFO;
    Logger.root.onRecord.listen((LogRecord record) {
      stdout.writeln('${record.level.name}: ${record.message}');
    });
  });

  test('RefreshToken live', () async {
    final String mnemonic = generateMnemonic();
    final LoginWithSignatureRequest request =
        await AccountSigner.signWithMnemonic(mnemonic);

    final AccountApi api = AccountApi();
    final Result<LoginResponse> loginResult = await api.loginWithSignature(
      request,
    );

    final LoginResponse login = loginResult.when(
      success: (LoginResponse value) => value,
      failure: (DexFailure failure) {
        throw StateError('Login failed: ${failure.message}');
      },
    );

    final String refreshToken = login.refreshToken ?? '';
    expect(refreshToken, isNotEmpty);

    final Result<LoginResponse> refreshResult = await api.refreshToken(
      RefreshTokenRequest(refreshToken: refreshToken),
    );

    final LoginResponse refreshed = refreshResult.when(
      success: (LoginResponse value) => value,
      failure: (DexFailure failure) {
        throw StateError('Refresh failed: ${failure.message}');
      },
    );

    Logger('dex.account.refresh').info(
      'Refresh response received '
      'accessToken=${_tokenState(refreshed.accessToken)} '
      'refreshToken=${_tokenState(refreshed.refreshToken)}',
    );

    expect(refreshed.accessToken, isNotEmpty);
    expect(refreshed.refreshToken, isNotEmpty);
  }, skip: runLive ? false : 'Set DEX_RUN_LIVE=1 to run');
}

String _tokenState(String? value) {
  final String token = value?.trim() ?? '';
  return token.isEmpty ? 'missing' : 'present';
}
