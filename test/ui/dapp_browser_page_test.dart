import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/pages/discovery/ui/dapp_browser_page.dart';

const String _providerIconDataUrl = 'data:image/webp;base64,test-icon';

void main() {
  test('evm provider injection script uses current chain id', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.baseMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('const DEFAULT_CHAIN_ID = "0x2105";'));
    expect(script, isNot(contains('const DEFAULT_CHAIN_ID = "0xb1";')));
    expect(script, isNot(contains('DEFAULT_NETWORK_VERSION')));
  });

  test('dapp origin key normalizes scheme host and default ports', () {
    expect(
      debugDappOriginKey(Uri.parse('https://Example.com:443/swap?a=1')),
      'https://example.com',
    );
    expect(
      debugDappOriginKey(Uri.parse('https://example.com:8443/swap')),
      'https://example.com:8443',
    );
    expect(
      debugDappOriginKey(Uri.parse('http://LOCALHOST:80/index.html')),
      'http://localhost',
    );
    expect(debugDappOriginKey(Uri.parse('data:text/html,test')), isEmpty);
  });

  test('dapp approval preview shortens raw contract addresses', () {
    expect(
      debugShortAddress('0x93F960a8DAB5A541e93e6DdaCD54F49a1750DE81'),
      '0x93F9...DE81',
    );
    expect(debugShortAddress('0x1234'), '0x1234');
  });

  test('dapp main frame navigation blocks unsafe schemes', () {
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('https://app.hskswap.com')),
      isTrue,
    );
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('http://localhost:8080')),
      isTrue,
    );
    expect(debugIsAllowedDappMainFrameUri(Uri.parse('about:blank')), isTrue);
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('http://app.hskswap.com')),
      isFalse,
    );
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('file:///tmp/dapp.html')),
      isFalse,
    );
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('data:text/html,test')),
      isFalse,
    );
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('javascript:alert(1)')),
      isFalse,
    );
    expect(
      debugIsAllowedDappMainFrameUri(Uri.parse('blob:https://example.com/id')),
      isFalse,
    );
  });

  test('dapp wallet origin only accepts https and debug loopback http', () {
    expect(
      debugIsAllowedDappWalletOrigin(Uri.parse('https://app.hskswap.com')),
      isTrue,
    );
    expect(
      debugIsAllowedDappWalletOrigin(Uri.parse('http://localhost:8080')),
      isTrue,
    );
    expect(
      debugIsAllowedDappWalletOrigin(Uri.parse('http://127.0.0.1:8080')),
      isTrue,
    );
    expect(
      debugIsAllowedDappWalletOrigin(Uri.parse('http://app.hskswap.com')),
      isFalse,
    );
    expect(debugIsAllowedDappWalletOrigin(Uri.parse('about:blank')), isFalse);
  });

  test('dapp browser hardens EVM provider injection and bridge origin', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, contains('forMainFrameOnly: true'));
    expect(source, isNot(contains('forMainFrameOnly: false')));
    expect(source, contains('JavaScriptHandlerFunctionData data'));
    expect(source, contains('isMainFrame: data.isMainFrame'));
    expect(source, contains('callerOrigin == currentOrigin'));
    expect(source, contains('_trustedEvmOrigins'));
    expect(source, contains('_connectedEvmOrigin'));
    expect(source, isNot(contains('_trustedEvmHosts')));
    expect(source, isNot(contains('_connectedEvmHost')));
  });

  test('evm provider injection script supports HashKey testnet', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.hskTestnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('const DEFAULT_CHAIN_ID = "0x85";'));
    expect(
      script,
      contains('this.networkVersion = parseInt(DEFAULT_CHAIN_ID, 16)'),
    );
  });

  test('evm provider injection script exposes runtime state sync', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('syncState(state)'));
    expect(script, contains('this._applyAccounts(state.accounts, false);'));
    expect(script, contains('this._applyChainId(state.chainId, false);'));
  });

  test('evm provider script reconnects accounts after permissions request', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains("case 'wallet_requestPermissions': {"));
    expect(
      script,
      contains("const accounts = await callNative('eth_accounts', []);"),
    );
    expect(script, contains('this._applyAccounts(accounts, true);'));
  });

  test('evm provider script preserves native error details', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('const error = createProviderError(result);'));
    expect(script, contains("error.name = 'ProviderRpcError';"));
    expect(script, contains('error.code = code;'));
    expect(script, contains('error.data = result.data;'));
    expect(script, contains('error.toString = () => message;'));
    expect(script, contains('data: error && error.data'));
  });

  test('dapp browser supports HSKSwap wallet call methods', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, contains("'wallet_sendTransaction' =>"));
    expect(source, contains("'wallet_sendCalls' =>"));
    expect(source, contains("'wallet_getCallsStatus' =>"));
    expect(source, contains("'wallet_showCallsStatus' =>"));
    expect(source, contains("'wallet_getCapabilities' =>"));
    expect(source, contains('Atomic batch transactions are not supported.'));
    expect(source, contains("'atomic': <String, dynamic>{"));
    expect(source, contains("'status': 'unsupported'"));
  });

  test('dapp browser tracks EIP-5792 call bundle ids', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, contains('_evmCallBatchTransactionHashes'));
    expect(source, contains("final String id = requestedId.isEmpty ? hash"));
    expect(source, contains('_evmCallBatchTransactionHashes[id] = hash;'));
    expect(source, contains('_evmCallBatchTransactionHashes[id];'));
    expect(source, isNot(contains('_evmCallBatchTransactionHashes[id] ?? id')));
    expect(source, contains('Duplicate call bundle id.'));
    expect(source, contains('Unknown call bundle id.'));
    expect(source, contains('code: 5710'));
    expect(source, contains('code: 5720'));
    expect(source, contains('code: 5730'));
    expect(source, contains('code: atomicRequired ? 5760 : 5740'));
    expect(source, contains('_rejectUnsupportedEvmCapabilities'));
    expect(source, contains('Unsupported non-optional capability'));
    expect(source, contains('code: 5700'));
  });

  test('dapp transaction send awaits before closing rpc client', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, contains('return await client.sendTransaction('));
    expect(source, isNot(contains('return client.sendTransaction(')));
  });

  test('dapp browser accepts common EVM transaction field aliases', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, contains("'data',"));
    expect(source, contains("'input',"));
    expect(source, contains("'gas',"));
    expect(source, contains("'gasLimit',"));
  });

  test('dapp transaction preview distinguishes approval from swap calls', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, contains("_erc20ApproveSelector = '095ea7b3'"));
    expect(source, contains('_decodeEvmApproveCall(data)'));
    expect(source, contains('approveTokenSpendingTitle'));
    expect(source, contains('approveTokenSpendingTitleUnknown'));
    expect(source, contains('authorizationToken'));
    expect(source, contains('authorizationAmount'));
    expect(source, contains('authorizedContractAndMethod'));
    expect(source, isNot(contains('detailFields')));
    expect(source, contains('_buildDappNetworkFields'));
    expect(source, contains('_formatApprovalSpenderValue'));
    expect(source, contains('_permit2ContractAddress'));
    expect(source, contains('unlimitedApprovalWarning'));
    expect(source, contains('confirmSwapTitle'));
    expect(source, contains('contractInteractionSummary'));
    expect(source, contains('_knownHskSwapHosts'));
    expect(source, contains('_hskUsdtContractAddress'));
    expect(source, contains('_hskUsdcContractAddress'));
    expect(source, contains('_hskTestnetUsdcContractAddress'));
    expect(source, isNot(contains('l10n.unknownToken')));
  });

  test('dapp transaction risk extraction includes approve spender', () {
    final Uint8List data = _hexToBytes(
      '095ea7b3'
      '${_abiAddressWord('0x3333333333333333333333333333333333333333')}'
      '${'0'.padLeft(64, '0')}',
    );

    expect(
      debugExtractDappTransactionRiskAddresses(
        accountAddress: '0x1111111111111111111111111111111111111111',
        toAddress: '0x2222222222222222222222222222222222222222',
        data: data,
      ),
      <String>[
        '0x1111111111111111111111111111111111111111',
        '0x2222222222222222222222222222222222222222',
        '0x3333333333333333333333333333333333333333',
      ],
    );
  });

  test('dapp transaction risk extraction includes ERC20 recipients', () {
    final Uint8List transfer = _hexToBytes(
      'a9059cbb'
      '${_abiAddressWord('0x4444444444444444444444444444444444444444')}'
      '${'0'.padLeft(64, '0')}',
    );
    final Uint8List transferFrom = _hexToBytes(
      '23b872dd'
      '${_abiAddressWord('0x5555555555555555555555555555555555555555')}'
      '${_abiAddressWord('0x6666666666666666666666666666666666666666')}'
      '${'0'.padLeft(64, '0')}',
    );

    expect(
      debugExtractDappTransactionRiskAddresses(
        accountAddress: '0x1111111111111111111111111111111111111111',
        toAddress: '0x2222222222222222222222222222222222222222',
        data: transfer,
      ),
      contains('0x4444444444444444444444444444444444444444'),
    );
    expect(
      debugExtractDappTransactionRiskAddresses(
        accountAddress: '0x1111111111111111111111111111111111111111',
        toAddress: '0x2222222222222222222222222222222222222222',
        data: transferFrom,
      ),
      containsAll(<String>[
        '0x5555555555555555555555555555555555555555',
        '0x6666666666666666666666666666666666666666',
      ]),
    );
  });

  test(
    'dapp transaction preview localization is available in all languages',
    () {
      final Map<String, dynamic> en =
          jsonDecode(File('lib/src/l10n/app_en.arb').readAsStringSync())
              as Map<String, dynamic>;
      final Map<String, dynamic> zh =
          jsonDecode(File('lib/src/l10n/app_zh.arb').readAsStringSync())
              as Map<String, dynamic>;
      const List<String> keys = <String>[
        'approveTokenSpendingTitle',
        'approveTokenSpendingTitleUnknown',
        'confirmSwapTitle',
        'contractInteractionSummary',
        'authorizationToken',
        'authorizationAmount',
        'authorizedContractAndMethod',
        'swapContract',
        'contractAddress',
        'method',
        'unknownMethod',
        'unlimitedApproval',
        'unlimitedTokenApproval',
        'tokenApprovalWarning',
        'unlimitedApprovalWarning',
        'swapTransactionWarning',
      ];

      for (final String key in keys) {
        expect(en[key], isA<String>(), reason: 'missing en $key');
        expect(zh[key], isA<String>(), reason: 'missing zh $key');
      }
    },
  );

  test('evm provider script announces EIP-6963 provider', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(
      script,
      contains("EIP6963_ANNOUNCE_EVENT = 'eip6963:announceProvider'"),
    );
    expect(
      script,
      contains("EIP6963_REQUEST_EVENT = 'eip6963:requestProvider'"),
    );
    expect(script, contains("name: 'HashKey Wallet'"));
    expect(script, contains("rdns: 'com.dex.wallet'"));
    expect(script, contains('icon: PROVIDER_ICON'));
    expect(script, contains('const PROVIDER_ICON = "$_providerIconDataUrl";'));
    expect(script, contains('new CustomEvent(EIP6963_ANNOUNCE_EVENT'));
    expect(script, contains('window.addEventListener(EIP6963_REQUEST_EVENT'));
    expect(script, contains('announceProvider();'));
  });

  test('evm provider script keeps legacy ethereum fallback', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('window.ethereum = provider;'));
    expect(script, contains('window.ethereum.providers = [provider];'));
    expect(
      script,
      contains("window.dispatchEvent(new Event('ethereum#initialized'))"),
    );
  });

  test('evm provider script supports one-shot event listeners', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('once(event, listener)'));
    expect(script, contains('this.removeListener(event, wrapped);'));
    expect(script, contains('return this.on(event, wrapped);'));
  });

  test('evm provider script exposes EIP-1193 compatibility state', () {
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: _providerIconDataUrl,
    );

    expect(script, contains('this.connected = true;'));
    expect(script, contains('this.providers = [this];'));
    expect(script, contains('this._metamask = {'));
    expect(script, contains('isUnlocked: async () => true'));
    expect(script, contains('addListener(event, listener)'));
    expect(script, contains('return this.connected;'));
    expect(
      script,
      isNot(contains("this.emit('connect', { chainId: this.chainId });")),
    );
  });

  test('dapp browser no longer injects Solana provider scripts', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();

    expect(source, isNot(contains('_solanaProviderInjectionScript')));
    expect(source, isNot(contains('dex_solana_bridge')));
    expect(source, isNot(contains('window.solana = provider')));
    expect(source, isNot(contains('window.phantom.solana')));
    expect(source, isNot(contains('solana#initialized')));
  });

  test('dapp signing and transaction requests require wallet verification', () {
    final File sourceFile = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    );
    final String source = sourceFile.readAsStringSync();
    final String accountSource = File(
      'lib/src/core/chain/evm/evm_account.dart',
    ).readAsStringSync();

    expect(source, contains("'personal_sign' => await _handleEvmPersonalSign"));
    expect(source, contains("'eth_sign' ||"));
    expect(source, isNot(contains('_handleEvmEthSign')));
    expect(accountSource, isNot(contains('signRawBytes')));
    expect(source, contains("'eth_sendTransaction' ||"));
    expect(source, contains('await _handleEvmSendTransaction(rawParams)'));
    expect(source, contains('WalletVerificationAction.dappSignMessage'));
    expect(source, contains('WalletVerificationAction.dappSendTransaction'));
    expect(source, contains('WalletVerificationTiming.beforeSigning'));
  });

  test('evm bridge forwards only explicit read-only rpc methods', () {
    expect(debugIsForwardableEvmRpcMethod('eth_blockNumber'), isTrue);
    expect(debugIsForwardableEvmRpcMethod('eth_call'), isTrue);
    expect(debugIsForwardableEvmRpcMethod('eth_estimateGas'), isTrue);
    expect(debugIsForwardableEvmRpcMethod('eth_getBalance'), isTrue);
    expect(debugIsForwardableEvmRpcMethod('eth_getTransactionReceipt'), isTrue);
    expect(debugIsForwardableEvmRpcMethod('net_peerCount'), isTrue);
    expect(debugIsForwardableEvmRpcMethod('web3_clientVersion'), isTrue);

    expect(debugIsForwardableEvmRpcMethod('eth_accounts'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('eth_requestAccounts'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('eth_sendRawTransaction'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('eth_sendTransaction'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('eth_sign'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('eth_signTransaction'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('eth_signTypedData_v4'), isFalse);
    expect(debugIsForwardableEvmRpcMethod('wallet_watchAsset'), isFalse);

    final String source = File(
      'lib/src/pages/discovery/ui/dapp_browser_page.dart',
    ).readAsStringSync();
    expect(source, isNot(contains("method.startsWith('eth_')")));
    expect(source, isNot(contains("method.startsWith('net_')")));
    expect(source, isNot(contains("method.startsWith('web3_')")));
  });

  test('evm provider script uses dapp wallet png icon', () {
    final List<int> assetBytes = File(
      'assets/images/dapp_wallet_icon.png',
    ).readAsBytesSync();
    final String providerIconDataUrl =
        'data:image/png;base64,${base64Encode(assetBytes)}';
    final String script = buildDexEvmProviderInjectionScript(
      EvmChainRegistry.ethereumMainnet,
      providerIconDataUrl: providerIconDataUrl,
    );
    final RegExpMatch? iconMatch = RegExp(
      r'const PROVIDER_ICON = ("[^"]+");',
    ).firstMatch(script);

    expect(iconMatch, isNotNull);
    expect(script, contains('const PROVIDER_ICON = "data:image/png;base64,'));
    expect(script, contains("name: 'HashKey Wallet'"));

    const String dataUrlPrefix = 'data:image/png;base64,';
    final String icon = jsonDecode(iconMatch!.group(1)!) as String;
    final List<int> embeddedBytes = base64Decode(
      icon.substring(dataUrlPrefix.length),
    );

    expect(icon, startsWith(dataUrlPrefix));
    expect(embeddedBytes, equals(assetBytes));
  });
}

String _abiAddressWord(String address) {
  final String normalized = address.toLowerCase().replaceFirst('0x', '');
  return normalized.padLeft(64, '0');
}

Uint8List _hexToBytes(String hex) {
  final Uint8List bytes = Uint8List(hex.length ~/ 2);
  for (int index = 0; index < hex.length; index += 2) {
    bytes[index ~/ 2] = int.parse(hex.substring(index, index + 2), radix: 16);
  }
  return bytes;
}
