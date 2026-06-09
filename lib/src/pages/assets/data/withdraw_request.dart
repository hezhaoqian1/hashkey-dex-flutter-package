import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'withdraw_request.freezed.dart';

/// Recipient transfer data in display units, not chain base units.
///
/// [amount] and [amountText] describe the amount sent to [toAddress]. For
/// native withdrawals where the UI input is a total wallet deduction, callers
/// must subtract the network fee before creating this request.
@freezed
abstract class DexWithdrawRequest with _$DexWithdrawRequest {
  const factory DexWithdrawRequest({
    required String assetId,
    required String assetSymbol,
    required String chainKey,
    String? tokenAddress,
    required String fromAddress,
    required String toAddress,
    required Decimal amount,
    required String amountText,
    required int assetDecimals,
    required bool isNative,
    @Default(<String, dynamic>{}) Map<String, dynamic> chainSpecific,
  }) = _DexWithdrawRequest;
}
