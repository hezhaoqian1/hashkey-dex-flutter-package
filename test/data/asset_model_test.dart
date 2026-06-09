import 'package:flutter_test/flutter_test.dart';
import 'package:decimal/decimal.dart';

import 'package:dex/src/pages/assets/data/asset_model.dart';

void main() {
  test('DexAsset.fromJson falls back when numeric fields are null', () {
    final DexAsset asset = DexAsset.fromJson(<String, dynamic>{
      'id': 'sol',
      'symbol': 'SOL',
      'name': 'Solana',
      'price_usd': null,
      'balance': null,
    });

    expect(asset.priceUsd, Decimal.zero);
    expect(asset.hasPrice, isFalse);
    expect(asset.balance, Decimal.zero);
    expect(asset.chainKey, 'hsk-mainnet');
    expect(asset.decimals, 18);
    expect(asset.isNative, isFalse);
  });

  test('DexAsset.fromJson parses numeric strings', () {
    final DexAsset asset = DexAsset.fromJson(<String, dynamic>{
      'id': 'sol',
      'symbol': 'SOL',
      'name': 'Solana',
      'price_usd': '148.22',
      'balance': '1.5',
    });

    expect(asset.priceUsd, Decimal.parse('148.22'));
    expect(asset.hasPrice, isTrue);
    expect(asset.balance, Decimal.parse('1.5'));
  });

  test('DexAsset.fromJson honors explicit price availability flag', () {
    final DexAsset asset = DexAsset.fromJson(<String, dynamic>{
      'id': 'zero-price',
      'symbol': 'ZERO',
      'name': 'Zero Price',
      'price_usd': '0',
      'has_price': true,
      'balance': '5',
    });

    expect(asset.priceUsd, Decimal.zero);
    expect(asset.hasPrice, isTrue);
  });

  test('DexAsset.fromJson parses EVM metadata fields', () {
    final DexAsset asset = DexAsset.fromJson(<String, dynamic>{
      'id': 'eth',
      'symbol': 'ETH',
      'name': 'Ethereum',
      'price_usd': 3500,
      'balance': 2,
      'chain_key': 'ethereum-mainnet',
      'contract_address': null,
      'token_icon': 'https://cdn.example.com/eth.png',
      'decimals': 18,
      'is_native': true,
    });

    expect(asset.chainKey, 'ethereum-mainnet');
    expect(asset.contractAddress, isNull);
    expect(asset.iconUrl, 'https://cdn.example.com/eth.png');
    expect(asset.decimals, 18);
    expect(asset.isNative, isTrue);
  });
}
