import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/env/dex_environment.dart';
import 'package:dex/src/core/http/http_config.dart';

void main() {
  test('defaults to qa environment when no override is provided', () {
    expect(DexEnvironment.current.type, DexEnvironmentType.qa);
    expect(
      DexEnvironment.current.apiBaseUrl,
      'https://api.example.invalid',
    );
  });

  test('defaults to qa for non-release builds without override', () {
    final DexEnvironment environment = DexEnvironment.resolveCurrent(
      null,
      isReleaseMode: false,
    );

    expect(environment.type, DexEnvironmentType.qa);
  });

  test('defaults to prod for release builds without override', () {
    final DexEnvironment environment = DexEnvironment.resolveCurrent(
      '',
      isReleaseMode: true,
    );

    expect(environment.type, DexEnvironmentType.prod);
    expect(environment.apiBaseUrl, 'https://wallet-api.example.invalid');
  });

  test('resolves prod aliases and chain rpc urls from one environment', () {
    final DexEnvironment environment = DexEnvironment.resolve('prd');

    expect(environment.type, DexEnvironmentType.prod);
    expect(environment.apiBaseUrl, 'https://wallet-api.example.invalid');
    expect(
      environment.evmRpcUrlFor(EvmChainRegistry.hskMainnetKey),
      environment.hskRpcUrl,
    );
    expect(
      environment.evmRpcUrlFor(EvmChainRegistry.hskTestnetKey),
      environment.hskTestnetRpcUrl,
    );
    expect(
      environment.evmRpcUrlFor(EvmChainRegistry.ethereumMainnetKey),
      environment.ethereumRpcUrl,
    );
    expect(
      environment.evmRpcUrlFor(EvmChainRegistry.arbitrumMainnetKey),
      environment.arbitrumRpcUrl,
    );
    expect(
      environment.evmRpcUrlFor(EvmChainRegistry.bscMainnetKey),
      environment.bscRpcUrl,
    );
    expect(
      environment.evmRpcUrlFor(EvmChainRegistry.baseMainnetKey),
      environment.baseRpcUrl,
    );
  });

  test('resolves supported evm chains by chain id', () {
    expect(
      EvmChainRegistry.resolveByChainId(177)?.key,
      EvmChainRegistry.hskMainnetKey,
    );
    expect(
      EvmChainRegistry.resolveByChainId(133)?.key,
      EvmChainRegistry.hskTestnetKey,
    );
    expect(
      EvmChainRegistry.resolveByChainId(42161)?.key,
      EvmChainRegistry.arbitrumMainnetKey,
    );
    expect(
      EvmChainRegistry.resolveByChainId(56)?.key,
      EvmChainRegistry.bscMainnetKey,
    );
    expect(
      EvmChainRegistry.resolveByChainId(8453)?.key,
      EvmChainRegistry.baseMainnetKey,
    );
    expect(EvmChainRegistry.resolveByChainId(999999), isNull);
  });

  test('explicit override wins over release-mode fallback', () {
    final DexEnvironment environment = DexEnvironment.resolveCurrent(
      'qa',
      isReleaseMode: true,
    );

    expect(environment.type, DexEnvironmentType.qa);
  });

  test('http config uses current environment defaults', () {
    final HttpConfig config = HttpConfig();

    expect(config.baseUrl, DexEnvironment.current.apiBaseUrl);
    expect(config.refreshPath, DexEnvironment.current.refreshPath);
  });
}
