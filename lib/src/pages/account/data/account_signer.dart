import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import 'login_with_signature_request.dart';

final class AccountSigner {
  static const String hashKeyChain = 'hashkey';

  static Future<LoginWithSignatureRequest> signWithMnemonic(
    String mnemonic, {
    int? timestampMs,
    String? registerId,
    int addressIndex = 0,
  }) async {
    final EvmAccount account = await EvmAccount.fromMnemonic(
      mnemonic,
      chain: EvmChainRegistry.hskMainnet,
      addressIndex: addressIndex,
    );
    final int issuedAt = timestampMs ?? DateTime.now().millisecondsSinceEpoch;
    final String message = _buildHashKeyLoginMessage(
      address: account.address,
      timestampMs: issuedAt,
    );
    final String signature = await account.signPersonalMessage(message);

    return LoginWithSignatureRequest(
      address: account.address,
      msg: message,
      signature: signature,
      registerId: registerId,
      chain: hashKeyChain,
    );
  }

  static String _buildHashKeyLoginMessage({
    required String address,
    required int timestampMs,
  }) {
    return 'HashKey DEX wants you to sign in with your Ethereum account:\n'
        '$address\n\n'
        'Chain: $hashKeyChain\n'
        'Chain ID: ${EvmChainRegistry.hskMainnet.chainId}\n'
        '$timestampMs';
  }
}
