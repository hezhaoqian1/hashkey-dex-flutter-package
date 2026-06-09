import '../../../core/result.dart';
import 'dapp_model.dart';

abstract interface class DexDappRepository {
  Future<Result<List<DexDapp>>> fetchDapps({String query = ''});
}
