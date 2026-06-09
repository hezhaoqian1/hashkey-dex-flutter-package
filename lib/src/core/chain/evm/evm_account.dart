import 'dart:convert';
import 'dart:typed_data';

import 'package:bip32_plus/bip32_plus.dart' as bip32;
import 'package:wallet/wallet.dart' show EthereumAddress;
import 'package:web3dart/web3dart.dart';

import '../crypto/mnemonic.dart';
import 'evm_chain.dart';

/// EVM account that supports BIP-39/BIP-44 derivation and message signing.
final class EvmAccount {
  EvmAccount._({
    required EthPrivateKey credentials,
    required this.chain,
    required this.privateKeyHex,
  }) : _credentials = credentials;

  static const String _derivationPathPrefix = "m/44'/60'/0'/0/";

  final EthPrivateKey _credentials;
  final EvmChainConfig chain;
  final String privateKeyHex;

  String get address => _credentials.address.eip55With0x;

  EthereumAddress get ethereumAddress => _credentials.address;

  static Future<EvmAccount> fromMnemonic(
    String mnemonic, {
    EvmChainConfig? chain,
    int addressIndex = 0,
  }) async {
    final String normalizedMnemonic = _normalizeMnemonic(mnemonic);
    if (!validateMnemonic(normalizedMnemonic)) {
      throw const FormatException('Invalid mnemonic phrase.');
    }
    if (addressIndex < 0) {
      throw const FormatException('Address index must not be negative.');
    }

    final Uint8List seed = mnemonicToSeed(normalizedMnemonic);
    final bip32.BIP32 root = bip32.BIP32.fromSeed(seed);
    final bip32.BIP32 child = root.derivePath(
      '$_derivationPathPrefix$addressIndex',
    );
    final Uint8List? privateKey = child.privateKey;
    if (privateKey == null || privateKey.length != 32) {
      throw const FormatException('Failed to derive private key.');
    }

    final String privateKeyHex = _toHex(privateKey, include0x: true);
    return fromPrivateKeyHex(
      privateKeyHex,
      chain: chain ?? EvmChainRegistry.hskMainnet,
    );
  }

  static Future<EvmAccount> fromPrivateKeyHex(
    String privateKey, {
    EvmChainConfig? chain,
  }) async {
    final String normalized = _normalizePrivateKey(privateKey);
    final EthPrivateKey credentials = EthPrivateKey.fromHex(normalized);

    return EvmAccount._(
      credentials: credentials,
      chain: chain ?? EvmChainRegistry.hskMainnet,
      privateKeyHex: normalized,
    );
  }

  Future<String> signPersonalMessage(String message) async {
    final Uint8List payload = Uint8List.fromList(utf8.encode(message));
    return signPersonalMessageBytes(payload);
  }

  String signPersonalMessageBytes(Uint8List payload) {
    final Uint8List signature = _credentials.signPersonalMessageToUint8List(
      payload,
    );
    return _toHex(signature, include0x: true);
  }

  static bool isValidAddress(String address) {
    final String normalized = address.trim();
    if (normalized.isEmpty) {
      return false;
    }
    try {
      EthereumAddress.fromHex(normalized);
      return true;
    } catch (_) {
      return false;
    }
  }

  static bool isValidPrivateKeyHex(String privateKey) {
    try {
      final String normalized = _normalizePrivateKey(privateKey);
      EthPrivateKey.fromHex(normalized);
      return true;
    } catch (_) {
      return false;
    }
  }

  static String _normalizeMnemonic(String value) {
    return value.trim().split(RegExp(r'\s+')).join(' ');
  }

  static String _normalizePrivateKey(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Private key is empty.');
    }

    final String hex = trimmed.startsWith('0x') || trimmed.startsWith('0X')
        ? trimmed.substring(2)
        : trimmed;
    if (!RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hex)) {
      throw const FormatException('Private key must be 32-byte hex.');
    }
    return '0x${hex.toLowerCase()}';
  }

  static String _toHex(Uint8List bytes, {required bool include0x}) {
    final StringBuffer buffer = StringBuffer();
    if (include0x) {
      buffer.write('0x');
    }
    for (final int byte in bytes) {
      buffer.write(byte.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
