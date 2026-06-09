import '../../errors/dex_exception.dart';
import 'solana_account.dart';

/// Signs serialized Solana transactions with the local wallet keypair.
abstract interface class SolanaSerializedTransactionSigner {
  Future<String> signSerializedTransaction({
    required SolanaAccount account,
    required String serializedTransaction,
    required String encoding,
  });
}

/// Default signer for encoded Solana transactions.
final class DefaultSolanaSerializedTransactionSigner
    implements SolanaSerializedTransactionSigner {
  const DefaultSolanaSerializedTransactionSigner();

  @override
  Future<String> signSerializedTransaction({
    required SolanaAccount account,
    required String serializedTransaction,
    required String encoding,
  }) async {
    throw const DexException('Solana is not supported yet.');
  }
}
