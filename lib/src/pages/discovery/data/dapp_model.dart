import 'package:freezed_annotation/freezed_annotation.dart';

part 'dapp_model.freezed.dart';

@freezed
abstract class DexDapp with _$DexDapp {
  const factory DexDapp({
    required String id,
    required String name,
    required String url,
    @Default('') String category,
    @Default('') String description,
    String? iconUrl,
  }) = _DexDapp;
}
