import 'dart:math';
import 'dart:typed_data';

import 'package:bip39_plus/bip39_plus.dart' as bip39;
import 'package:pointycastle/export.dart';

String generateMnemonic() {
  final mnemonic = bip39.generateMnemonic(
    strength: 128,
    randomBytes: secureRandom().nextBytes,
  );
  return mnemonic;
}

bool validateMnemonic(String mnemonic) {
  return bip39.validateMnemonic(mnemonic);
}

Uint8List mnemonicToSeed(String mnemonic) {
  return bip39.mnemonicToSeed(mnemonic);
}

FortunaRandom secureRandom() {
  final random = Random.secure();
  final seeds = List<int>.generate(32, (index) => random.nextInt(256));
  return FortunaRandom()..seed(KeyParameter(Uint8List.fromList(seeds)));
}
