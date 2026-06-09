import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/pages/account/data/login_response.dart';
import 'package:dex/src/pages/account/data/login_with_signature_request.dart';
import 'package:dex/src/pages/account/data/refresh_token_request.dart';

void main() {
  test('LoginWithSignatureRequest omits null fields', () {
    const LoginWithSignatureRequest request = LoginWithSignatureRequest(
      address: '0xabc',
      signature: 'sig',
      chain: 'hashkey',
    );

    final Map<String, dynamic> json = request.toJson();

    expect(json['address'], '0xabc');
    expect(json['signature'], 'sig');
    expect(json['chain'], 'hashkey');
    expect(json.containsKey('msg'), isFalse);
    expect(json.containsKey('register_id'), isFalse);
    expect(json.containsKey('chain_id'), isFalse);
    expect(json.containsKey('signature_type'), isFalse);
  });

  test('LoginResponse parses snake case fields', () {
    final LoginResponse response = LoginResponse.fromJson(<String, dynamic>{
      'access_token': 'a',
      'refresh_token': 'r',
      'expires_in': '3600',
      'wallet_id': 'wallet',
      'address': 'addr',
    });

    expect(response.accessToken, 'a');
    expect(response.refreshToken, 'r');
    expect(response.expiresIn, 3600);
    expect(response.walletId, 'wallet');
    expect(response.address, 'addr');
  });

  test('RefreshTokenRequest omits null fields', () {
    const RefreshTokenRequest request = RefreshTokenRequest(refreshToken: 'r');

    final Map<String, dynamic> json = request.toJson();

    expect(json['refresh_token'], 'r');
  });
}
