import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/http/http_error.dart';
import 'package:dex/src/core/result.dart';
import 'package:dex/src/pages/withdraw/data/solana_treasury_withdraw_api.dart';

void main() {
  test('TreasuryWithdrawApi maps build response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/custody/withdrawals/build');
          expect(options.queryParameters, isEmpty);
          expect(options.data, <String, dynamic>{
            'chain': 'solana',
            'source_address': 'source-address',
            'destination_address': 'destination-address',
            'token_address': '',
            'amount': '1.25',
            'chain_specific': <String, dynamic>{'priority': true},
          });

          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'transfer_id': 'transfer-1',
                  'status': 1,
                  'unsigned_transaction': 'unsigned-tx',
                  'chain': 'solana',
                  'unsigned_transaction_encoding': 'base64',
                  'build_metadata': <String, dynamic>{
                    'network_fee_lamports': '5000',
                  },
                },
              },
            ),
          );
        },
      ),
    );

    final TreasuryWithdrawApi api = TreasuryWithdrawApi(client: client);
    final Result<TreasuryBuildResult> result = await api.buildWithdrawal(
      const TreasuryBuildWithdrawalRequest(
        chain: 'solana',
        sourceAddress: 'source-address',
        destinationAddress: 'destination-address',
        tokenAddress: '',
        amount: '1.25',
        chainSpecific: <String, dynamic>{'priority': true},
      ),
    );

    expect(result, isA<Success<TreasuryBuildResult>>());
    final TreasuryBuildResult build =
        (result as Success<TreasuryBuildResult>).value;
    expect(build.transferId, 'transfer-1');
    expect(build.status, TreasuryWithdrawalStatus.awaitingSignature);
    expect(build.unsignedTransaction, 'unsigned-tx');
    expect(build.unsignedTransactionEncoding, 'base64');
    expect(build.buildMetadata?['network_fee_lamports'], '5000');
  });

  test('TreasuryWithdrawApi maps submit response', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          expect(options.path, '/v1/dex_service/custody/withdrawals/submit');
          expect(options.queryParameters, isEmpty);
          expect(options.data, <String, dynamic>{
            'transfer_id': 'transfer-1',
            'signed_transaction': 'signed-tx',
            'signed_transaction_encoding': 'base64',
            'chain_specific': <String, dynamic>{'broadcast': true},
          });

          handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: <String, dynamic>{
                'data': <String, dynamic>{
                  'transfer_id': 'transfer-1',
                  'status': 2,
                  'chain_tx_hash': 'chain-hash',
                  'chain': 'solana',
                  'submitted_at': <String, dynamic>{
                    'seconds': 1776319439,
                    'nanos': 496253004,
                  },
                },
              },
            ),
          );
        },
      ),
    );

    final TreasuryWithdrawApi api = TreasuryWithdrawApi(client: client);
    final Result<TreasurySubmitResult> result = await api.submitWithdrawal(
      const TreasurySubmitWithdrawalRequest(
        transferId: 'transfer-1',
        signedTransaction: 'signed-tx',
        signedTransactionEncoding: 'base64',
        chainSpecific: <String, dynamic>{'broadcast': true},
      ),
    );

    expect(result, isA<Success<TreasurySubmitResult>>());
    final TreasurySubmitResult submission =
        (result as Success<TreasurySubmitResult>).value;
    expect(submission.transferId, 'transfer-1');
    expect(submission.status, TreasuryWithdrawalStatus.submitted);
    expect(submission.chainTxHash, 'chain-hash');
    expect(
      submission.submittedAt,
      DateTime.fromMillisecondsSinceEpoch(
        1776319439496,
        isUtc: true,
      ).toIso8601String(),
    );
  });

  test('TreasuryWithdrawApi maps KYT guard block to user message', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response<dynamic>(
                requestOptions: options,
                statusCode: 200,
                data: <String, dynamic>{
                  'status': <String, dynamic>{
                    'code': 2610,
                    'message':
                        'kyt guard blocked address 0xabc via provider slowmist: risk_level=High',
                  },
                },
              ),
              error: const HttpError(
                code: 2610,
                message:
                    'kyt guard blocked address 0xabc via provider slowmist: risk_level=High',
              ),
              type: DioExceptionType.badResponse,
            ),
          );
        },
      ),
    );

    final TreasuryWithdrawApi api = TreasuryWithdrawApi(client: client);
    final Result<TreasuryBuildResult> result = await api.buildWithdrawal(
      const TreasuryBuildWithdrawalRequest(
        chain: 'hashkey',
        sourceAddress: 'source-address',
        destinationAddress: 'destination-address',
        tokenAddress: 'hsk',
        amount: '1.25',
      ),
    );

    expect(result, isA<Failure<TreasuryBuildResult>>());
    final DexFailure failure = (result as Failure<TreasuryBuildResult>).failure;
    expect(
      failure.message,
      'This address did not pass the security risk check. Transfers are not supported.',
    );
  });

  test('TreasuryWithdrawApi keeps non-2610 KYT errors unchanged', () async {
    final Dio client = Dio();
    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              error: const HttpError(
                code: 2606,
                message: 'kyt provider slowmist unavailable',
              ),
              type: DioExceptionType.badResponse,
            ),
          );
        },
      ),
    );

    final TreasuryWithdrawApi api = TreasuryWithdrawApi(client: client);
    final Result<TreasuryBuildResult> result = await api.buildWithdrawal(
      const TreasuryBuildWithdrawalRequest(
        chain: 'hashkey',
        sourceAddress: 'source-address',
        destinationAddress: 'destination-address',
        tokenAddress: 'hsk',
        amount: '1.25',
      ),
    );

    expect(result, isA<Failure<TreasuryBuildResult>>());
    final DexFailure failure = (result as Failure<TreasuryBuildResult>).failure;
    expect(failure.message, 'kyt provider slowmist unavailable');
  });
}
