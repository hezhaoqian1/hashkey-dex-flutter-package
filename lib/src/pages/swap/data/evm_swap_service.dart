import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/errors/dex_exception.dart';
import '../../../core/result.dart';
import '../../../core/storage/wallet_mnemonic_repository.dart';
import '../../assets/data/evm_asset_api_chain.dart';
import 'evm_swap_api.dart';
import 'evm_swap_signer.dart';
import 'evm_token_allowance_gateway.dart';

part 'evm_swap_service.freezed.dart';

@freezed
abstract class EvmSwapExecutionRequest with _$EvmSwapExecutionRequest {
  const factory EvmSwapExecutionRequest({
    required String chainKey,
    required String wallet,
    required String inputMint,
    required String outputMint,
    required String amount,
    required int slippageBps,
    @Default(true) bool onlyDirectRoutes,
  }) = _EvmSwapExecutionRequest;
}

@freezed
abstract class EvmSwapExecutionResult with _$EvmSwapExecutionResult {
  const factory EvmSwapExecutionResult({
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
    required EvmSignedSwapTransaction signedTransaction,
    required EvmSwapSubmitResult submission,
    @Default(<String>[]) List<String> approvalTransactionHashes,
  }) = _EvmSwapExecutionResult;
}

abstract interface class EvmSwapService {
  Future<EvmSwapExecutionResult> executeSwap(EvmSwapExecutionRequest request);
}

/// Validates that a backend-built swap transaction matches user intent.
abstract interface class EvmSwapIntentValidator {
  Future<void> validateSwapBuild({
    required EvmSwapExecutionRequest request,
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  });
}

/// Strict default validator for backend-built swap transactions.
final class DefaultEvmSwapIntentValidator implements EvmSwapIntentValidator {
  const DefaultEvmSwapIntentValidator();

  @override
  Future<void> validateSwapBuild({
    required EvmSwapExecutionRequest request,
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  }) async {
    final String expectedChain = normalizeEvmAssetApiChain(request.chainKey);
    _requireSameText(
      actual: quote.chainId,
      expected: expectedChain,
      message: 'Swap quote chain mismatch.',
    );
    _requireSameText(
      actual: build.chainId,
      expected: expectedChain,
      message: 'Swap build chain mismatch.',
    );
    _requireSameText(
      actual: build.aggregator,
      expected: quote.aggregator,
      message: 'Swap aggregator mismatch.',
    );

    final EvmSwapPayload payload = build.evmPayload;
    final String fromAddress = payload.fromAddress?.trim() ?? '';
    if (fromAddress.isNotEmpty &&
        !_sameSwapAddress(fromAddress, account.address)) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    final int? payloadChainId = _parseNullableSwapInt(
      payload.chainId ?? payload.rawPayload['chainId'],
      fieldName: 'chainId',
    );
    if (payloadChainId != null && payloadChainId != chain.chainId) {
      throw const DexException('Swap transaction chain mismatch.');
    }

    final BigInt requestAmount = _parsePositiveSwapBaseUnits(
      request.amount,
      message: 'Invalid swap amount.',
    );
    final BigInt quoteAmount = _parsePositiveSwapBaseUnits(
      quote.quote.inAmount,
      message: 'Invalid swap quote amount.',
    );
    if (quoteAmount != requestAmount) {
      throw const DexException('Swap quote amount mismatch.');
    }
    if (quote.quote.slippageBps != request.slippageBps) {
      throw const DexException('Swap slippage mismatch.');
    }

    _validateOptionalSwapAsset(
      quote.chainSpecific['inputMint'],
      request.inputMint,
      'Swap quote input token mismatch.',
    );
    _validateOptionalSwapAsset(
      quote.chainSpecific['outputMint'],
      request.outputMint,
      'Swap quote output token mismatch.',
    );
    _validateOptionalSwapAmount(
      quote.chainSpecific['amountIn'],
      requestAmount,
      'Swap quote amount mismatch.',
    );
    _validateOptionalSwapAmount(
      build.chainSpecific['amountIn'],
      requestAmount,
      'Swap build amount mismatch.',
    );

    if (!EvmAccount.isValidAddress(payload.to)) {
      throw const DexException('Invalid swap transaction recipient.');
    }
    final BigInt valueWei = _parseSwapBaseUnits(
      payload.value,
      message: 'Invalid swap transaction value.',
    );
    if (_isNativeSwapAsset(request.inputMint)) {
      if (valueWei != requestAmount) {
        throw const DexException('Swap native value mismatch.');
      }
    } else if (valueWei != BigInt.zero) {
      throw const DexException('Swap token transaction value mismatch.');
    }

    final String data = payload.data.trim();
    if (!data.toLowerCase().startsWith('0x') || data.length < 10) {
      throw const DexException('Swap transaction calldata is required.');
    }

    throw const DexException(
      'Swap transaction method is not supported by local validation.',
    );
  }
}

/// Executes the HashKey/EVM swap lifecycle with the local wallet.
final class LocalWalletEvmSwapService implements EvmSwapService {
  LocalWalletEvmSwapService({
    WalletMnemonicRepository? walletRepository,
    EvmSwapQuoteSource? quoteSource,
    EvmSwapBuildSource? buildSource,
    EvmSwapSubmitSource? submitSource,
    EvmSwapTransactionSigner? transactionSigner,
    EvmTokenAllowanceGateway? allowanceGateway,
    EvmSwapIntentValidator? intentValidator,
    bool enabled = false,
  }) : _walletRepository =
           walletRepository ?? KeychainWalletMnemonicRepository(),
       _quoteSource = quoteSource ?? EvmSwapApi(),
       _buildSource = buildSource ?? EvmSwapApi(),
       _submitSource = submitSource ?? EvmSwapApi(),
       _transactionSigner =
           transactionSigner ?? const DefaultEvmSwapTransactionSigner(),
       _allowanceGateway = allowanceGateway ?? RpcEvmTokenAllowanceGateway(),
       _intentValidator =
           intentValidator ?? const DefaultEvmSwapIntentValidator(),
       _enabled = enabled;

  static const int _maxApprovalRounds = 3;

  final WalletMnemonicRepository _walletRepository;
  final EvmSwapQuoteSource _quoteSource;
  final EvmSwapBuildSource _buildSource;
  final EvmSwapSubmitSource _submitSource;
  final EvmSwapTransactionSigner _transactionSigner;
  final EvmTokenAllowanceGateway _allowanceGateway;
  final EvmSwapIntentValidator _intentValidator;
  final bool _enabled;

  @override
  Future<EvmSwapExecutionResult> executeSwap(
    EvmSwapExecutionRequest request,
  ) async {
    if (!_enabled) {
      throw const DexException('Swap is currently disabled.');
    }

    final EvmChainConfig chain = EvmChainRegistry.resolve(request.chainKey);
    final EvmAccount account = await _resolveAccount(chain);
    final String requestedWallet = request.wallet.trim();
    if (requestedWallet.isNotEmpty &&
        requestedWallet.toLowerCase() != account.address.toLowerCase()) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    EvmSwapQuote quote = await _fetchQuote(request, account);
    EvmSwapBuildResult build = await _buildSwap(request, account, quote);
    await _validateSwapBuild(
      validator: _intentValidator,
      request: request,
      account: account,
      chain: chain,
      quote: quote,
      build: build,
    );
    final List<String> approvalTransactionHashes = <String>[];
    _EvmSwapApprovalTarget? approvedTarget;
    int approvalRounds = 0;
    while (true) {
      final _EvmSwapApprovalTarget? target = _resolveApprovalTarget(
        request: request,
        quote: quote,
        build: build,
      );
      if (target == null || approvedTarget?.covers(target) == true) {
        break;
      }
      if (approvalRounds >= _maxApprovalRounds) {
        throw const DexException(
          'Swap approval could not be confirmed for the refreshed route.',
        );
      }

      final List<String> hashes = await _allowanceGateway.ensureAllowance(
        account: account,
        chain: chain,
        tokenAddress: target.tokenAddress,
        spenderAddress: target.spenderAddress,
        requiredAmount: target.requiredAmount,
      );
      if (hashes.isEmpty) {
        break;
      }
      approvalTransactionHashes.addAll(hashes);
      approvedTarget = target;
      approvalRounds++;
      quote = await _fetchQuote(request, account);
      build = await _buildSwap(request, account, quote);
      await _validateSwapBuild(
        validator: _intentValidator,
        request: request,
        account: account,
        chain: chain,
        quote: quote,
        build: build,
      );
    }
    final EvmSignedSwapTransaction signed = await _transactionSigner
        .signSwapTransaction(
          account: account,
          chain: chain,
          payload: build.evmPayload,
        );
    final EvmSwapSubmitResult submission = await _submitSwap(
      request: request,
      quote: quote,
      build: build,
      signed: signed,
    );
    return EvmSwapExecutionResult(
      quote: quote,
      build: build,
      signedTransaction: signed,
      submission: submission,
      approvalTransactionHashes: List<String>.unmodifiable(
        approvalTransactionHashes,
      ),
    );
  }

  Future<void> _validateSwapBuild({
    required EvmSwapIntentValidator validator,
    required EvmSwapExecutionRequest request,
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  }) {
    return validator.validateSwapBuild(
      request: request,
      account: account,
      chain: chain,
      quote: quote,
      build: build,
    );
  }

  Future<EvmAccount> _resolveAccount(EvmChainConfig chain) async {
    final WalletCredential? credential = await _walletRepository
        .readWalletCredential();
    if (credential == null) {
      throw const DexException('Local wallet is unavailable.');
    }

    try {
      return switch (credential) {
        MnemonicWalletCredential(:final String mnemonic) =>
          EvmAccount.fromMnemonic(mnemonic, chain: chain),
      };
    } catch (_) {
      throw const DexException(
        'Current wallet credential cannot sign EVM transactions.',
      );
    }
  }

  Future<EvmSwapQuote> _fetchQuote(
    EvmSwapExecutionRequest request,
    EvmAccount account,
  ) async {
    final Result<EvmSwapQuote> result = await _quoteSource.fetchQuote(
      EvmSwapQuoteRequest(
        chainKey: request.chainKey,
        wallet: account.address,
        inputMint: request.inputMint,
        outputMint: request.outputMint,
        amount: request.amount,
        slippageBps: request.slippageBps,
        onlyDirectRoutes: request.onlyDirectRoutes,
      ),
    );
    return _requireSuccess(result);
  }

  Future<EvmSwapBuildResult> _buildSwap(
    EvmSwapExecutionRequest request,
    EvmAccount account,
    EvmSwapQuote quote,
  ) async {
    final Result<EvmSwapBuildResult> result = await _buildSource
        .buildSwapTransaction(
          EvmSwapBuildRequest(
            chainKey: request.chainKey,
            userPublicKey: account.address,
            aggregatorPayload: quote.aggregatorPayload,
            chainSpecific: quote.chainSpecific,
          ),
        );
    return _requireSuccess(result);
  }

  Future<EvmSwapSubmitResult> _submitSwap({
    required EvmSwapExecutionRequest request,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
    required EvmSignedSwapTransaction signed,
  }) async {
    final Result<EvmSwapSubmitResult> result = await _submitSource.submitSwap(
      EvmSwapSubmitRequest(
        chainKey: request.chainKey,
        signedTransaction: signed.signedTransaction,
        txHash: signed.txHash,
        chainSpecific: <String, dynamic>{
          ...quote.chainSpecific,
          ...build.chainSpecific,
        },
      ),
    );
    return _requireSuccess(result);
  }

  _EvmSwapApprovalTarget? _resolveApprovalTarget({
    required EvmSwapExecutionRequest request,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  }) {
    final String? tokenAddress = _resolveErc20InputToken(
      request: request,
      quote: quote,
      build: build,
    );
    if (tokenAddress == null) {
      return null;
    }

    final String? spenderAddress = _resolveApprovalSpender(
      quote: quote,
      build: build,
    );
    if (spenderAddress == null) {
      throw const DexException('Swap approval spender is unavailable.');
    }

    return _EvmSwapApprovalTarget(
      tokenAddress: tokenAddress,
      spenderAddress: spenderAddress,
      requiredAmount: _parsePositiveBaseUnits(quote.quote.inAmount),
    );
  }

  String? _resolveErc20InputToken({
    required EvmSwapExecutionRequest request,
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  }) {
    if (_isNativeInput(request.inputMint) || _hasNativeValue(build)) {
      return null;
    }

    final String tokenAddress =
        _readString(quote.chainSpecific['inputMint']) ?? request.inputMint;
    if (!_isErc20Address(tokenAddress)) {
      return null;
    }
    return tokenAddress.trim();
  }

  String? _resolveApprovalSpender({
    required EvmSwapQuote quote,
    required EvmSwapBuildResult build,
  }) {
    final List<String?> candidates = <String?>[
      build.evmPayload.spender,
      _readString(build.chainSpecific['spender']),
      _readString(quote.chainSpecific['spender']),
      _readString(build.chainSpecific['swapRouter02Address']),
      _readString(quote.chainSpecific['swapRouter02Address']),
      build.evmPayload.to,
    ];
    for (final String? candidate in candidates) {
      if (_isErc20Address(candidate)) {
        return candidate!.trim();
      }
    }
    return null;
  }

  BigInt _parsePositiveBaseUnits(String value) {
    final BigInt? parsed = BigInt.tryParse(value.trim());
    if (parsed == null || parsed <= BigInt.zero) {
      throw const DexException('Invalid swap approval amount.');
    }
    return parsed;
  }

  bool _isErc20Address(String? value) {
    final String normalized = value?.trim() ?? '';
    if (normalized.isEmpty ||
        normalized.toLowerCase() == 'native' ||
        normalized.toLowerCase() == 'hsk' ||
        normalized == '0x0000000000000000000000000000000000000000') {
      return false;
    }
    return EvmAccount.isValidAddress(normalized);
  }

  bool _isNativeInput(String value) {
    final String normalized = value.trim().toLowerCase();
    return normalized.isEmpty ||
        normalized == 'native' ||
        normalized == 'hsk' ||
        normalized == '0x0000000000000000000000000000000000000000';
  }

  bool _hasNativeValue(EvmSwapBuildResult build) {
    final BigInt? value = _parseNullableBaseUnits(build.evmPayload.value);
    return value != null && value > BigInt.zero;
  }

  BigInt? _parseNullableBaseUnits(String value) {
    final String normalized = value.trim();
    if (normalized.isEmpty) {
      return null;
    }
    if (normalized.startsWith('0x') || normalized.startsWith('0X')) {
      return BigInt.tryParse(normalized.substring(2), radix: 16);
    }
    return BigInt.tryParse(normalized);
  }

  String? _readString(Object? value) {
    if (value is String) {
      final String trimmed = value.trim();
      return trimmed.isEmpty ? null : trimmed;
    }
    return null;
  }

  T _requireSuccess<T>(Result<T> result) {
    return switch (result) {
      Success<T>(:final T value) => value,
      Failure<T>(failure: final DexFailure failure) => throw DexException(
        failure.message,
      ),
    };
  }
}

void _requireSameText({
  required String actual,
  required String expected,
  required String message,
}) {
  if (actual.trim().toLowerCase() != expected.trim().toLowerCase()) {
    throw DexException(message);
  }
}

bool _sameSwapAddress(String actual, String expected) {
  return actual.trim().toLowerCase() == expected.trim().toLowerCase();
}

void _validateOptionalSwapAsset(
  Object? value,
  String expected,
  String message,
) {
  final String? actual = _readSwapString(value);
  if (actual == null) {
    return;
  }
  if (actual.toLowerCase() != expected.trim().toLowerCase()) {
    throw DexException(message);
  }
}

void _validateOptionalSwapAmount(
  Object? value,
  BigInt expected,
  String message,
) {
  final Object? data = value;
  if (data == null) {
    return;
  }
  final BigInt actual = _parseSwapBaseUnits(data, message: message);
  if (actual != expected) {
    throw DexException(message);
  }
}

String? _readSwapString(Object? value) {
  if (value is String) {
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  return null;
}

bool _isNativeSwapAsset(String value) {
  final String normalized = value.trim().toLowerCase();
  return normalized.isEmpty ||
      normalized == 'native' ||
      normalized == 'hsk' ||
      normalized == '0x0000000000000000000000000000000000000000';
}

BigInt _parsePositiveSwapBaseUnits(String value, {required String message}) {
  final BigInt parsed = _parseSwapBaseUnits(value, message: message);
  if (parsed <= BigInt.zero) {
    throw DexException(message);
  }
  return parsed;
}

BigInt _parseSwapBaseUnits(Object? value, {required String message}) {
  final BigInt? parsed = _parseNullableSwapBigInt(value);
  if (parsed == null) {
    throw DexException(message);
  }
  return parsed;
}

int? _parseNullableSwapInt(Object? value, {required String fieldName}) {
  final BigInt? parsed = _parseNullableSwapBigInt(value);
  if (parsed == null) {
    return null;
  }
  if (parsed < BigInt.zero || parsed > BigInt.from(0x7fffffff)) {
    throw DexException('Swap transaction $fieldName is too large.');
  }
  return parsed.toInt();
}

BigInt? _parseNullableSwapBigInt(Object? value) {
  if (value == null) {
    return null;
  }
  if (value is BigInt) {
    return value;
  }
  if (value is int) {
    return BigInt.from(value);
  }
  if (value is num) {
    return BigInt.from(value.toInt());
  }
  if (value is String) {
    final String normalized = value.trim();
    if (normalized.isEmpty) {
      return null;
    }
    try {
      if (normalized.startsWith('0x') || normalized.startsWith('0X')) {
        return BigInt.parse(normalized.substring(2), radix: 16);
      }
      return BigInt.parse(normalized);
    } catch (_) {
      return null;
    }
  }
  return null;
}

final class _EvmSwapApprovalTarget {
  const _EvmSwapApprovalTarget({
    required this.tokenAddress,
    required this.spenderAddress,
    required this.requiredAmount,
  });

  final String tokenAddress;
  final String spenderAddress;
  final BigInt requiredAmount;

  bool covers(_EvmSwapApprovalTarget other) {
    return tokenAddress.toLowerCase() == other.tokenAddress.toLowerCase() &&
        spenderAddress.toLowerCase() == other.spenderAddress.toLowerCase() &&
        requiredAmount >= other.requiredAmount;
  }
}
