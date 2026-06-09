import '../../errors/dex_exception.dart';

class SolanaAccount {
  const SolanaAccount._();

  static Future<SolanaAccount> fromMnemonic(
    String mnemonic, {
    int account = 0,
    int change = 0,
  }) async {
    throw const DexException('Solana is not supported yet.');
  }

  String get address => throw const DexException('Solana is not supported yet.');

  Future<String> signPersonalMessage(String message) async {
    throw const DexException('Solana is not supported yet.');
  }

  static bool isValidAddress(String address) {
    return false;
  }
}
