// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solana_treasury_withdraw_api.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TreasuryBuildWithdrawalRequest _$TreasuryBuildWithdrawalRequestFromJson(
  Map<String, dynamic> json,
) => _TreasuryBuildWithdrawalRequest(
  chain: json['chain'] as String,
  sourceAddress: json['source_address'] as String,
  destinationAddress: json['destination_address'] as String,
  tokenAddress: json['token_address'] as String,
  amount: json['amount'] as String,
  chainSpecific:
      json['chain_specific'] as Map<String, dynamic>? ??
      const <String, dynamic>{},
);

Map<String, dynamic> _$TreasuryBuildWithdrawalRequestToJson(
  _TreasuryBuildWithdrawalRequest instance,
) => <String, dynamic>{
  'chain': instance.chain,
  'source_address': instance.sourceAddress,
  'destination_address': instance.destinationAddress,
  'token_address': instance.tokenAddress,
  'amount': instance.amount,
  'chain_specific': instance.chainSpecific,
};

_TreasuryBuildWithdrawal _$TreasuryBuildWithdrawalFromJson(
  Map<String, dynamic> json,
) => _TreasuryBuildWithdrawal(
  transferId: json['transfer_id'] as String,
  status: _readWithdrawalStatus(json['status']),
  unsignedTransaction: json['unsigned_transaction'] as String,
  chain: json['chain'] as String,
  unsignedTransactionEncoding: json['unsigned_transaction_encoding'] as String,
  buildMetadata: json['build_metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$TreasuryBuildWithdrawalToJson(
  _TreasuryBuildWithdrawal instance,
) => <String, dynamic>{
  'transfer_id': instance.transferId,
  'status': _$TreasuryWithdrawalStatusEnumMap[instance.status]!,
  'unsigned_transaction': instance.unsignedTransaction,
  'chain': instance.chain,
  'unsigned_transaction_encoding': instance.unsignedTransactionEncoding,
  'build_metadata': instance.buildMetadata,
};

const _$TreasuryWithdrawalStatusEnumMap = {
  TreasuryWithdrawalStatus.unspecified: 'unspecified',
  TreasuryWithdrawalStatus.awaitingSignature: 'awaitingSignature',
  TreasuryWithdrawalStatus.submitted: 'submitted',
};

_TreasurySubmitWithdrawalRequest _$TreasurySubmitWithdrawalRequestFromJson(
  Map<String, dynamic> json,
) => _TreasurySubmitWithdrawalRequest(
  transferId: json['transfer_id'] as String,
  signedTransaction: json['signed_transaction'] as String,
  signedTransactionEncoding: json['signed_transaction_encoding'] as String,
  chainSpecific:
      json['chain_specific'] as Map<String, dynamic>? ??
      const <String, dynamic>{},
);

Map<String, dynamic> _$TreasurySubmitWithdrawalRequestToJson(
  _TreasurySubmitWithdrawalRequest instance,
) => <String, dynamic>{
  'transfer_id': instance.transferId,
  'signed_transaction': instance.signedTransaction,
  'signed_transaction_encoding': instance.signedTransactionEncoding,
  'chain_specific': instance.chainSpecific,
};

_TreasurySubmitWithdrawal _$TreasurySubmitWithdrawalFromJson(
  Map<String, dynamic> json,
) => _TreasurySubmitWithdrawal(
  transferId: json['transfer_id'] as String,
  status: _readWithdrawalStatus(json['status']),
  chainTxHash: json['chain_tx_hash'] as String,
  chain: json['chain'] as String,
  submittedAt: _readSubmittedAt(json['submitted_at']),
);

Map<String, dynamic> _$TreasurySubmitWithdrawalToJson(
  _TreasurySubmitWithdrawal instance,
) => <String, dynamic>{
  'transfer_id': instance.transferId,
  'status': _$TreasuryWithdrawalStatusEnumMap[instance.status]!,
  'chain_tx_hash': instance.chainTxHash,
  'chain': instance.chain,
  'submitted_at': _writeSubmittedAt(instance.submittedAt),
};
