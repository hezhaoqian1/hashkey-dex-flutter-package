import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/discovery/data/dapp_model.dart';
import 'package:dex/src/pages/discovery/data/in_memory_dapp_repository.dart';

void main() {
  test('in-memory dapp repository defaults to HSKSwap', () async {
    final InMemoryDexDappRepository repository = InMemoryDexDappRepository();

    final Result<List<DexDapp>> result = await repository.fetchDapps();
    expect(result.isSuccess, isTrue);

    final List<DexDapp> dapps = (result as Success<List<DexDapp>>).value;
    expect(
      dapps,
      contains(
        const DexDapp(
          id: 'dapp_hskswap',
          name: 'HSKSwap',
          url: 'https://hskswap-qa.hashkeychain.net/',
          category: 'Dex',
          description: 'HashKey Chain swap interface.',
          iconUrl: 'assets/svgs/hskswap.svg',
        ),
      ),
    );
    expect(dapps, hasLength(1));
    expect(
      dapps.any((DexDapp dapp) => dapp.url.toLowerCase().contains('jup.ag')),
      isFalse,
    );
    expect(
      dapps.any((DexDapp dapp) => dapp.url.toLowerCase().contains('solana')),
      isFalse,
    );
  });
}
