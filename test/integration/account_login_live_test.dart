import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/pages/account/data/account_api.dart';
import 'package:dex/src/pages/account/data/login_with_signature_request.dart';

void main() {
  final Map<String, String> env = Platform.environment;
  final String? address = env['DEX_TEST_ADDRESS'];
  final String? msg = env['DEX_TEST_MSG'];
  final String? signature = env['DEX_TEST_SIGNATURE'];
  final String? registerId = env['DEX_TEST_REGISTER_ID'];
  final String? chain = env['DEX_TEST_CHAIN'];

  final bool configured = <String?>[
    address,
    msg,
    signature,
    chain,
  ].every((String? value) => value != null && value.isNotEmpty);

  test(
    'LoginWithSignature live',
    () async {
      final AccountApi api = AccountApi();
      final LoginWithSignatureRequest request = LoginWithSignatureRequest(
        address: address,
        msg: msg,
        signature: signature,
        registerId: registerId?.isEmpty ?? true ? null : registerId,
        chain: chain!,
      );

      final result = await api.loginWithSignature(request);

      expect(result.isSuccess, isTrue);
    },
    skip: configured
        ? false
        : 'Set DEX_TEST_ADDRESS/MSG/SIGNATURE/CHAIN to run',
  );
}
