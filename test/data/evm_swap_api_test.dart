import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/assets/data/asset_chain_keys.dart';
import 'package:dex/src/pages/swap/data/evm_swap_api.dart';

const String _wallet = '0xC882b111A75C0c657fC507C04FbFcD2cC984F071';
const String _inputMint = '0xB210D2120d57b758EE163cFfb43e73728c471Cf1';
const String _outputMint = '0xF1B50eD67A9e2CC94Ad3c477779E2d4cBfFf9029';

void main() {
  test('EvmSwapApi maps quote request and response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/quotes');
          expect(options.data, <String, dynamic>{
            'aggregator': 'AGGREGATOR_HASHKEY',
            'chainId': 'hashkey',
            'userContext': <String, dynamic>{'wallet': _wallet},
            'quoteRequest': <String, dynamic>{
              'inputMint': _inputMint,
              'outputMint': _outputMint,
              'amount': '1000000000000000000',
              'slippageBps': 100,
              'onlyDirectRoutes': true,
            },
          });

          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: _quoteResponse(),
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapQuote> result = await api.fetchQuote(
      const EvmSwapQuoteRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        wallet: _wallet,
        inputMint: _inputMint,
        outputMint: _outputMint,
        amount: '1000000000000000000',
        slippageBps: 100,
      ),
    );

    expect(result, isA<Success<EvmSwapQuote>>());
    final EvmSwapQuote quote = (result as Success<EvmSwapQuote>).value;
    expect(quote.chainId, 'hashkey');
    expect(quote.aggregator, 'AGGREGATOR_HASHKEY');
    expect(quote.quote.inAmount, '1000000000000000000');
    expect(quote.quote.outAmount, '162468');
    expect(quote.quote.slippageBps, 100);
    expect(quote.quote.expiresAt, DateTime.parse('2026-05-05T10:00:13.059Z'));
    expect(
      quote.aggregatorPayload['selectedRoute'],
      isA<Map<String, dynamic>>(),
    );
    expect(quote.aggregatorPayload['selectedRoute']['feeTier'], 3000);
    expect(quote.aggregatorPayload['selectedRoute']['amountOut'], '162468');
    expect(quote.chainSpecific['chainId'], 177);
    expect(quote.chainSpecific['inputMint'], _inputMint.toLowerCase());
  });

  test('EvmSwapApi maps build request and EVM payload', () async {
    final Map<String, dynamic> aggregatorPayload = <String, dynamic>{
      'aggregator': 'hashkey',
      'selectedRoute': <String, dynamic>{
        'feeTier': 3000,
        'amountOut': '162468',
      },
    };
    final Map<String, dynamic> chainSpecific = <String, dynamic>{
      'chainId': 177,
      'amountIn': '1000000000000000000',
      'selectedFeeTier': 3000,
    };
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/swaps.build');
          expect(options.data, <String, dynamic>{
            'aggregator': 'AGGREGATOR_HASHKEY',
            'chainId': 'hashkey',
            'aggregatorPayload': aggregatorPayload,
            'userPublicKey': _wallet,
            'chainSpecific': chainSpecific,
            'source_address': _wallet,
          });

          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: _buildResponse(),
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapBuildResult> result = await api.buildSwapTransaction(
      EvmSwapBuildRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        userPublicKey: _wallet,
        aggregatorPayload: aggregatorPayload,
        chainSpecific: chainSpecific,
      ),
    );

    expect(result, isA<Success<EvmSwapBuildResult>>());
    final EvmSwapBuildResult build =
        (result as Success<EvmSwapBuildResult>).value;
    expect(build.chainId, 'hashkey');
    expect(build.aggregator, 'AGGREGATOR_HASHKEY');
    expect(build.evmPayload.to, '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3');
    expect(build.evmPayload.data, startsWith('0x414bf389'));
    expect(build.evmPayload.value, '0');
    expect(
      build.evmPayload.spender,
      '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
    );
    expect(build.evmPayload.gasLimit, '74300');
    expect(build.evmPayload.gasPriceWei, '1000252');
    expect(build.evmPayload.unsignedTx, startsWith('0xf9012a'));
    expect(build.evmPayload.rawPayload['amountOutMinimum'], '160843');
  });

  test('EvmSwapApi maps plain JSON quote payloads', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'chainId': 'hashkey',
                'aggregator': 'AGGREGATOR_HASHKEY',
                'quote': <String, dynamic>{
                  'inAmount': '100',
                  'outAmount': '99',
                  'slippageBps': 50,
                },
                'aggregatorPayload': <String, dynamic>{'aggregator': 'hashkey'},
                'chainSpecific': <String, dynamic>{'chainId': 177},
              },
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapQuote> result = await api.fetchQuote(
      const EvmSwapQuoteRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        wallet: _wallet,
        inputMint: _inputMint,
        outputMint: _outputMint,
        amount: '100',
        slippageBps: 50,
      ),
    );

    expect(result, isA<Success<EvmSwapQuote>>());
    final EvmSwapQuote quote = (result as Success<EvmSwapQuote>).value;
    expect(quote.quote.outAmount, '99');
    expect(quote.aggregatorPayload['aggregator'], 'hashkey');
  });

  test('EvmSwapApi returns failure on invalid quote payload', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{'data': <String, dynamic>{}},
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapQuote> result = await api.fetchQuote(
      const EvmSwapQuoteRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        wallet: _wallet,
        inputMint: _inputMint,
        outputMint: _outputMint,
        amount: '100',
        slippageBps: 50,
      ),
    );

    expect(result, isA<Failure<EvmSwapQuote>>());
    final DexFailure failure = (result as Failure<EvmSwapQuote>).failure;
    expect(failure.message, 'Invalid swap quote response payload.');
  });

  test('EvmSwapApi maps submit request and response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/api/v1/swaps');
          expect(options.data, <String, dynamic>{
            'chainId': 'hashkey',
            'signedTransaction': '0xf86c',
            'txHash': '0xsubmit-hash',
            'chainSpecific': <String, dynamic>{'chainId': 177},
          });

          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: _submitResponse(),
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapSubmitResult> result = await api.submitSwap(
      const EvmSwapSubmitRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        signedTransaction: '0xf86c',
        txHash: '0xsubmit-hash',
        chainSpecific: <String, dynamic>{'chainId': 177},
      ),
    );

    expect(result, isA<Success<EvmSwapSubmitResult>>());
    final EvmSwapSubmitResult submission =
        (result as Success<EvmSwapSubmitResult>).value;
    expect(submission.txHash, '0xsubmit-hash');
    expect(submission.chainId, 'hashkey');
    expect(submission.status, EvmSwapTransactionStatus.broadcasted);
    expect(submission.submittedAt, DateTime.parse('2026-05-05T11:00:00.000Z'));
    expect(submission.chainSpecific['chainId'], 177);
  });

  test('EvmSwapApi maps submit status strings', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'txHash': '0xsuccess-hash',
                'chainId': 'hashkey',
                'status': 'TX_STATUS_SUCCESS',
              },
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapSubmitResult> result = await api.submitSwap(
      const EvmSwapSubmitRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        signedTransaction: '0xf86c',
      ),
    );

    expect(result, isA<Success<EvmSwapSubmitResult>>());
    final EvmSwapSubmitResult submission =
        (result as Success<EvmSwapSubmitResult>).value;
    expect(submission.status, EvmSwapTransactionStatus.success);
  });

  test('EvmSwapApi maps gateway status errors', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'status': <String, dynamic>{
                  'code': -10001,
                  'message':
                      'missing wallet field for rate limit: source_address',
                },
              },
            ),
          );
        },
      ),
    );

    final EvmSwapApi api = EvmSwapApi(client: client);
    final Result<EvmSwapBuildResult> result = await api.buildSwapTransaction(
      const EvmSwapBuildRequest(
        chainKey: DexAssetChainKeys.hskMainnet,
        userPublicKey: _wallet,
        aggregatorPayload: <String, dynamic>{'aggregator': 'hashkey'},
        chainSpecific: <String, dynamic>{'chainId': 177},
      ),
    );

    expect(result, isA<Failure<EvmSwapBuildResult>>());
    final DexFailure failure = (result as Failure<EvmSwapBuildResult>).failure;
    expect(
      failure.message,
      'missing wallet field for rate limit: source_address',
    );
  });
}

Map<String, dynamic> _quoteResponse() {
  return <String, dynamic>{
    'request_id': 'request-1',
    'status': <String, dynamic>{'code': 0, 'message': 'OK'},
    'data': <String, dynamic>{
      'aggregator': 5,
      'chain_id': 'hashkey',
      'quote': <String, dynamic>{
        'in_amount': '1000000000000000000',
        'out_amount': '162468',
        'price_impact_pct': '',
        'slippage_bps': 100,
        'expires_at': <String, dynamic>{
          'seconds': 1777975213,
          'nanos': 59000000,
        },
        'platform_fee_bps': '0',
        'priority_fee_lamports': '0',
      },
      'aggregator_payload': _struct(<String, dynamic>{
        'aggregator': _string('hashkey'),
        'selectedRoute': _struct(<String, dynamic>{
          'feeTier': _number(3000),
          'amountOut': _string('162468'),
        }),
      }),
      'chain_specific': _struct(<String, dynamic>{
        'chainId': _number(177),
        'inputMint': _string(_inputMint.toLowerCase()),
        'amountIn': _string('1000000000000000000'),
      }),
    },
  };
}

Map<String, dynamic> _buildResponse() {
  return <String, dynamic>{
    'request_id': 'request-2',
    'status': <String, dynamic>{'code': 0, 'message': 'OK'},
    'data': <String, dynamic>{
      'aggregator': 5,
      'chain_id': 'hashkey',
      'aggregator_payload': _struct(<String, dynamic>{
        'router': _string('0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3'),
      }),
      'chain_specific': _struct(<String, dynamic>{'chainId': _number(177)}),
      'evm_payload': _struct(<String, dynamic>{
        'to': _string('0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3'),
        'data': _string('0x414bf389'),
        'value': _string('0'),
        'from': _string(_wallet.toLowerCase()),
        'spender': _string('0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3'),
        'gasLimit': _string('74300'),
        'gasPriceWei': _string('1000252'),
        'unsignedTx': _string('0xf9012a'),
        'unsignedTxEncoding': _string('hex'),
        'nonce': _string('14'),
        'txType': _string('legacy'),
        'amountOutMinimum': _string('160843'),
      }),
    },
  };
}

Map<String, dynamic> _submitResponse() {
  return <String, dynamic>{
    'request_id': 'request-3',
    'status': <String, dynamic>{'code': 0, 'message': 'OK'},
    'data': <String, dynamic>{
      'tx_hash': '0xsubmit-hash',
      'chain_id': 'hashkey',
      'status': 2,
      'submitted_at': <String, dynamic>{'seconds': 1777978800, 'nanos': 0},
      'chain_specific': _struct(<String, dynamic>{'chainId': _number(177)}),
    },
  };
}

Map<String, dynamic> _struct(Map<String, dynamic> fields) {
  return <String, dynamic>{'fields': fields};
}

Map<String, dynamic> _string(String value) {
  return <String, dynamic>{'string_value': value};
}

Map<String, dynamic> _number(num value) {
  return <String, dynamic>{'number_value': value};
}
