import 'dart:async';
import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import '../../../core/amount/amount_units.dart';
import '../../../core/auth/wallet_local_auth_messages.dart';
import '../../../core/auth/wallet_local_authenticator.dart';
import '../../../core/auth/wallet_verification_gate.dart';
import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/errors/dex_exception.dart';
import '../../../core/format/number_formatters.dart';
import '../../../core/ui/dex_toast.dart';
import '../../../l10n/dex_localizations.dart';
import '../../../l10n/dex_service_error_localizations.dart';
import '../../../theme/dex_colors.dart';
import '../../../widgets/dex_back_app_bar.dart';
import '../../assets/data/asset_chain_keys.dart';
import '../../assets/data/asset_model.dart';
import '../../assets/data/withdraw_request.dart';

/// Estimated native EVM network fee details for a withdrawal.
final class DexWithdrawNetworkFeeEstimate {
  const DexWithdrawNetworkFeeEstimate({
    required this.feeWei,
    this.gasPriceWei,
    this.gasLimit,
  });

  final BigInt feeWei;
  final BigInt? gasPriceWei;
  final int? gasLimit;
}

enum DexWithdrawReceiptStatus { pending, success, failure }

/// Submitted transfer receipt details used by the result page.
final class DexWithdrawReceiptSnapshot {
  const DexWithdrawReceiptSnapshot({required this.status, this.actualFeeWei});

  final DexWithdrawReceiptStatus status;
  final BigInt? actualFeeWei;
}

/// Estimates the native EVM network fee for a withdrawal.
typedef DexWithdrawNetworkFeeEstimator =
    Future<DexWithdrawNetworkFeeEstimate> Function({
      required EvmChainConfig chain,
      required String fromAddress,
      required String toAddress,
      required BigInt amountBaseUnits,
      required String? tokenAddress,
    });

/// Polls a chain for a submitted transfer receipt.
typedef DexWithdrawReceiptPoller =
    Future<DexWithdrawReceiptSnapshot> Function({
      required EvmChainConfig chain,
      required String txHash,
    });

class DexWithdrawPage extends StatefulWidget {
  const DexWithdrawPage({
    required this.assets,
    required this.walletAddress,
    this.selectedAsset,
    this.onSubmitted,
    this.verificationGate,
    this.enableDynamicFeeEstimation = true,
    this.networkFeeEstimator,
    this.receiptPoller,
    this.networkFeeHttpClient,
    super.key,
  });

  final List<DexAsset> assets;
  final DexAsset? selectedAsset;
  final String? walletAddress;
  final Future<String> Function(DexWithdrawRequest request)? onSubmitted;
  final WalletVerificationGate? verificationGate;
  final bool enableDynamicFeeEstimation;
  final DexWithdrawNetworkFeeEstimator? networkFeeEstimator;
  @visibleForTesting
  final DexWithdrawReceiptPoller? receiptPoller;
  @visibleForTesting
  final http.Client? networkFeeHttpClient;

  @override
  State<DexWithdrawPage> createState() => _DexWithdrawPageState();
}

class _DexWithdrawPageState extends State<DexWithdrawPage> {
  static const int _solanaFixedFeeLamports = 5000;
  static const int _nativeTokenDecimals = 18;
  static const int _maxSupportedTokenDecimals = 18;
  static const int _hashKeyMaxFeeReserveUnits = 5;
  static const int _defaultNativeTransferGasLimit = 21000;
  static const int _defaultTokenTransferGasLimit = 65000;
  static const String _hashKeyGasPriceOracleAddress =
      '0x420000000000000000000000000000000000000F';
  static const String _hashKeyL1FeeSelector = '0x49948e0e';
  static const String _hashKeyL1FeeUpperBoundSelector = '0xf1c7a58b';

  static const Color _textColor = Color(0xFF18181B);
  static const Color _subTextColor = Color(0xFF70707B);
  static const Color _hintColor = Color(0xFFA1A1AA);
  static const Color _borderColor = Color(0xFFE4E4E7);
  static const Color _inputBackground = Color(0xFFFAFAFA);
  static const Color _warnBackground = Color(0xFFF6F6F8);

  late final DexAsset _asset;
  late final TextEditingController _addressController;
  late final TextEditingController _amountController;

  bool _submitting = false;
  bool _networkFeeLoading = false;
  BigInt _networkFeeBaseUnits = BigInt.zero;
  BigInt? _networkGasPriceWei;
  int? _networkGasLimit;
  Timer? _feeDebounce;
  int _feeRequestId = 0;

  @override
  void initState() {
    super.initState();
    _asset = _resolveAsset(widget.assets, widget.selectedAsset);
    _addressController = TextEditingController()..addListener(_onInputChanged);
    _amountController = TextEditingController()..addListener(_onInputChanged);
    _networkFeeBaseUnits = _defaultNetworkFeeBaseUnits;
    if (_shouldEstimateDynamicFee) {
      Future<void>.microtask(_estimateNetworkFee);
    }
  }

  @override
  void dispose() {
    _feeDebounce?.cancel();
    _addressController
      ..removeListener(_onInputChanged)
      ..dispose();
    _amountController
      ..removeListener(_onInputChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    final Decimal amount = _currentAmount;
    final String feeText = _formatBaseUnitsAsFeeDisplayText(
      _currentTotalNetworkFeeBaseUnits,
      decimals: _feeDecimals,
    );
    final String receiveAmountText = _currentReceiveAmountText;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const DexBackAppBar(),
        body: CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 160),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.withdrawHeader(_asset.symbol),
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        height: 44 / 36,
                        color: _textColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _FieldLabel(l10n.address),
                    const SizedBox(height: 8),
                    _AddressInput(
                      controller: _addressController,
                      onPaste: _pasteAddress,
                      hintText: _addressHintText,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: <Widget>[
                        _FieldLabel(l10n.amount),
                        const Spacer(),
                        Text(
                          l10n.balance,
                          style: TextStyle(fontSize: 12, color: _hintColor),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${DexNumberFormatters.withThousandsFloor(_asset.balance, fractionDigits: dexAmountPrecisionDecimalDigits, trimTrailingZeros: true)} ${_asset.symbol}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _textColor,
                          ),
                        ),
                        const SizedBox(width: 2),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _AmountInput(
                      controller: _amountController,
                      symbol: _asset.symbol,
                      onMaxPressed: _fillMax,
                      maxDecimalDigits: _withdrawInputDecimalDigits,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '≈ '
                      '${DexNumberFormatters.usd(_estimatedUsd(amount), fractionDigits: amount > Decimal.one ? 2 : 6)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: _subTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        resizeToAvoidBottomInset: false,
        bottomSheet: _WithdrawBottomSheet(
          feeText: feeText,
          feeUnit: _feeSymbol,
          feeLoading: _networkFeeLoading,
          amountText: receiveAmountText,
          amountUnit: _asset.symbol,
          enabled: _isValidSubmit && !_submitting,
          submitting: _submitting,
          onSubmit: _handleSubmitPressed,
        ),
      ),
    );
  }

  DexAsset _resolveAsset(List<DexAsset> assets, DexAsset? selectedAsset) {
    if (assets.isEmpty) {
      return DexAsset(
        id: 'hsk',
        symbol: 'HSK',
        name: 'HashKey',
        priceUsd: Decimal.zero,
        hasPrice: false,
        balance: Decimal.zero,
        balanceBaseUnits: '0',
        chainKey: DexAssetChainKeys.hskMainnet,
        isNative: true,
      );
    }

    if (selectedAsset != null) {
      for (final DexAsset asset in assets) {
        if (_isSameAsset(asset, selectedAsset)) {
          return asset;
        }
      }
    }

    for (final DexAsset asset in assets) {
      if (asset.isNative) {
        return asset;
      }
    }

    return assets.first;
  }

  bool _isSameAsset(DexAsset left, DexAsset right) {
    final String leftContract =
        left.contractAddress?.trim().toLowerCase() ?? '';
    final String rightContract =
        right.contractAddress?.trim().toLowerCase() ?? '';
    if (leftContract.isNotEmpty || rightContract.isNotEmpty) {
      return left.chainKey == right.chainKey && leftContract == rightContract;
    }
    return left.chainKey == right.chainKey && left.id == right.id;
  }

  Future<void> _pasteAddress() async {
    final ClipboardData? data = await Clipboard.getData('text/plain');
    if (!mounted) {
      return;
    }
    final String value = data?.text?.trim() ?? '';
    if (value.isEmpty) {
      return;
    }
    if (!_isValidAddress(value)) {
      _showError(context.dexL10n.clipboardAddressInvalid(_networkLabel));
      return;
    }
    _addressController.text = value;
  }

  void _fillMax() {
    _amountController.text = _formatBaseUnitsAsAmountText(
      _floorBaseUnitsToMaxPrecision(_maxWithdrawSendableBaseUnits),
      decimals: _assetDecimals,
    );
  }

  void _handleSubmitPressed() {
    final String? validationError = _submissionValidationError();
    if (validationError != null) {
      _showError(validationError);
      return;
    }
    _openConfirmSheet();
  }

  Future<void> _openConfirmSheet() async {
    if (_shouldEstimateDynamicFee) {
      await _estimateNetworkFee();
      if (!mounted) {
        return;
      }
    }
    if (!mounted) {
      return;
    }
    final String? validationError = _submissionValidationError();
    if (validationError != null) {
      _showError(validationError);
      return;
    }
    final String feeText = _formatBaseUnitsAsFeeDisplayText(
      _currentTotalNetworkFeeBaseUnits,
      decimals: _feeDecimals,
    );
    final String receiveAmountText = _currentReceiveAmountText;
    final String withdrawAmountText = _formatBaseUnitsAsAmountText(
      _currentAmountBaseUnits,
      decimals: _assetDecimals,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      constraints: const BoxConstraints(maxWidth: 430),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return _WithdrawConfirmSheet(
          networkLabel: _networkLabel,
          warningText: _confirmWarningText,
          address: _addressController.text.trim(),
          withdrawAmountText: withdrawAmountText,
          feeText: feeText,
          feeUnit: _feeSymbol,
          receiveAmountText: receiveAmountText,
          amountUnit: _asset.symbol,
          onConfirm: _submit,
        );
      },
    );
  }

  Future<void> _submit() async {
    final String? validationError = _submissionValidationError();
    if (validationError != null) {
      _showError(validationError);
      return;
    }

    final String toAddress = _addressController.text.trim();
    final BigInt transferAmountBaseUnits = _currentTransferAmountBaseUnits;
    setState(() {
      _submitting = true;
    });

    try {
      final DexWithdrawRequest request = DexWithdrawRequest(
        assetId: _asset.id,
        assetSymbol: _asset.symbol,
        chainKey: _asset.chainKey,
        tokenAddress: _asset.contractAddress,
        fromAddress: widget.walletAddress?.trim() ?? '',
        toAddress: toAddress,
        amount: _baseUnitsToDecimal(
          transferAmountBaseUnits,
          decimals: _assetDecimals,
        ),
        amountText: _formatBaseUnitsAsAmountText(
          transferAmountBaseUnits,
          decimals: _assetDecimals,
        ),
        assetDecimals: _assetDecimals,
        isNative: _asset.isNative,
        chainSpecific: _withdrawChainSpecific,
      );

      final Future<String> Function(DexWithdrawRequest request)? callback =
          widget.onSubmitted;
      if (callback == null) {
        _showError(context.dexL10n.withdrawServiceUnavailable);
        return;
      }

      final WalletLocalAuthResult authResult =
          await _verifyTransferSubmission();
      if (!mounted) {
        return;
      }
      if (!authResult.isAuthenticated) {
        _showError(walletLocalAuthFailureMessage(context, authResult.failure));
        return;
      }

      final String txHash = (await callback(request)).trim();

      if (!mounted) {
        return;
      }
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (BuildContext context) {
            return DexWithdrawResultPage(
              request: request,
              networkLabel: _networkLabel,
              txHash: txHash,
              transferAmountText: request.amountText,
              transferAmountUnit: _asset.symbol,
              feeText: _formatBaseUnitsAsFeeDisplayText(
                _currentTotalNetworkFeeBaseUnits,
                decimals: _feeDecimals,
              ),
              feeUnit: _feeSymbol,
              feeDecimals: _feeDecimals,
              receiptPoller: widget.receiptPoller,
            );
          },
        ),
      );
    } on DexException catch (error) {
      _showError(_displayMessageForDexException(error));
    } catch (_) {
      if (!mounted) {
        return;
      }
      _showError(context.dexL10n.withdrawFailedRetry);
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
        });
      }
    }
  }

  void _showError(String message) {
    if (!mounted) {
      return;
    }
    DexToast.show(context, message);
  }

  @WalletVerificationRequired(
    WalletVerificationAction.transfer,
    timing: WalletVerificationTiming.beforeSigning,
  )
  Future<WalletLocalAuthResult> _verifyTransferSubmission() {
    final WalletVerificationGate verificationGate =
        widget.verificationGate ??
        LocalAuthWalletVerificationGate(
          localAuthenticator: LocalAuthWalletAuthenticator(),
        );
    return verificationGate.verify(
      action: WalletVerificationAction.transfer,
      localizedReason: context.dexL10n.verifyToTransfer,
    );
  }

  void _onInputChanged() {
    if (!mounted) {
      return;
    }
    _feeDebounce?.cancel();
    final bool shouldEstimate = _shouldEstimateDynamicFee;
    setState(() {
      _networkFeeBaseUnits = _defaultNetworkFeeBaseUnits;
      _networkGasPriceWei = null;
      _networkGasLimit = null;
      _networkFeeLoading = shouldEstimate;
    });
    if (!shouldEstimate) {
      _feeRequestId++;
      return;
    }
    _feeDebounce = Timer(const Duration(milliseconds: 350), () {
      _estimateNetworkFee();
    });
  }

  String _displayMessageForDexException(DexException error) {
    return dexServiceLocalizedMessageForError(error.cause, context.dexL10n) ??
        error.message;
  }

  Future<void> _estimateNetworkFee() async {
    if (!mounted) {
      return;
    }
    if (!_shouldEstimateDynamicFee) {
      if (_networkFeeLoading) {
        setState(() {
          _networkFeeLoading = false;
        });
      }
      return;
    }
    if (_isSolanaNetwork) {
      final BigInt fixedFee = _defaultNetworkFeeBaseUnits;
      if (_networkFeeBaseUnits == fixedFee && !_networkFeeLoading) {
        return;
      }
      setState(() {
        _networkFeeBaseUnits = fixedFee;
        _networkFeeLoading = false;
      });
      return;
    }

    final int requestId = ++_feeRequestId;
    setState(() {
      _networkFeeLoading = true;
    });

    try {
      final EvmChainConfig chain = EvmChainRegistry.resolve(_asset.chainKey);
      final String fromAddress = widget.walletAddress?.trim() ?? '';
      final String toAddress = _addressController.text.trim();
      final BigInt valueWei =
          DexAmountUnits.parseAmountTextToBaseUnits(
            _amountController.text,
            decimals: _assetDecimals,
          ) ??
          BigInt.zero;
      final DexWithdrawNetworkFeeEstimate estimate =
          await _estimateEvmNetworkFee(
            chain: chain,
            fromAddress: fromAddress,
            toAddress: toAddress,
            amountBaseUnits: valueWei,
            tokenAddress: _asset.isNative ? null : _asset.contractAddress,
          );
      if (!mounted || requestId != _feeRequestId) {
        return;
      }
      setState(() {
        _networkFeeBaseUnits = estimate.feeWei;
        _networkGasPriceWei = estimate.gasPriceWei;
        _networkGasLimit = estimate.gasLimit;
        _networkFeeLoading = false;
      });
    } catch (_) {
      if (!mounted || requestId != _feeRequestId) {
        return;
      }
      setState(() {
        _networkFeeBaseUnits = _defaultNetworkFeeBaseUnits;
        _networkGasPriceWei = null;
        _networkGasLimit = null;
        _networkFeeLoading = false;
      });
    }
  }

  Future<DexWithdrawNetworkFeeEstimate> _estimateEvmNetworkFee({
    required EvmChainConfig chain,
    required String fromAddress,
    required String toAddress,
    required BigInt amountBaseUnits,
    required String? tokenAddress,
  }) async {
    final DexWithdrawNetworkFeeEstimator? estimator =
        widget.networkFeeEstimator;
    if (estimator != null) {
      return estimator(
        chain: chain,
        fromAddress: fromAddress,
        toAddress: toAddress,
        amountBaseUnits: amountBaseUnits,
        tokenAddress: tokenAddress,
      );
    }

    EtherAmount? gasPrice;
    final bool isTokenTransfer = tokenAddress?.trim().isNotEmpty == true;
    BigInt gasLimit = BigInt.from(
      isTokenTransfer
          ? _defaultTokenTransferGasLimit
          : _defaultNativeTransferGasLimit,
    );
    final http.Client httpClient = widget.networkFeeHttpClient ?? http.Client();
    final bool ownsHttpClient = widget.networkFeeHttpClient == null;
    final Web3Client client = Web3Client(chain.rpcUrl, httpClient);
    try {
      gasPrice = await client.getGasPrice();

      final String normalizedTokenAddress = tokenAddress?.trim() ?? '';
      if (normalizedTokenAddress.isNotEmpty &&
          !EvmAccount.isValidAddress(normalizedTokenAddress)) {
        throw const DexException('Invalid token contract address.');
      }
      EthereumAddress? sender;
      EthereumAddress? recipient;
      Uint8List? transferData;
      if (EvmAccount.isValidAddress(fromAddress) &&
          EvmAccount.isValidAddress(toAddress)) {
        sender = EthereumAddress.fromHex(fromAddress);
        recipient = EthereumAddress.fromHex(toAddress);
        try {
          final BigInt estimatedGas;
          if (normalizedTokenAddress.isNotEmpty) {
            transferData = _encodeErc20TransferData(
              recipient: recipient,
              amount: amountBaseUnits,
            );
            estimatedGas = await client.estimateGas(
              sender: sender,
              to: EthereumAddress.fromHex(normalizedTokenAddress),
              data: transferData,
            );
          } else {
            estimatedGas = await client.estimateGas(
              sender: sender,
              to: recipient,
              value: EtherAmount.inWei(amountBaseUnits),
            );
          }
          if (estimatedGas > BigInt.zero) {
            gasLimit = estimatedGas;
          }
        } catch (_) {
          // Keep the conservative default gas limit and still try to include
          // HashKey L1 fee below.
        }
      }

      final BigInt executionFeeWei = gasPrice.getInWei * gasLimit;
      final BigInt l1FeeWei = await _estimateHashKeyL1Fee(
        client: client,
        chain: chain,
        sender: sender,
        recipient: recipient,
        amountBaseUnits: amountBaseUnits,
        tokenAddress: normalizedTokenAddress,
        transferData: transferData,
        gasPrice: gasPrice,
        gasLimit: gasLimit.toInt(),
      );
      return DexWithdrawNetworkFeeEstimate(
        feeWei: executionFeeWei + l1FeeWei,
        gasPriceWei: gasPrice.getInWei,
        gasLimit: gasLimit.toInt(),
      );
    } catch (_) {
      if (gasPrice != null) {
        return DexWithdrawNetworkFeeEstimate(
          feeWei: gasPrice.getInWei * gasLimit,
          gasPriceWei: gasPrice.getInWei,
          gasLimit: gasLimit.toInt(),
        );
      }
      rethrow;
    } finally {
      await client.dispose();
      if (ownsHttpClient) {
        httpClient.close();
      }
    }
  }

  Future<BigInt> _estimateHashKeyL1Fee({
    required Web3Client client,
    required EvmChainConfig chain,
    required EthereumAddress? sender,
    required EthereumAddress? recipient,
    required BigInt amountBaseUnits,
    required String tokenAddress,
    required Uint8List? transferData,
    required EtherAmount gasPrice,
    required int gasLimit,
  }) async {
    if (chain.key != DexAssetChainKeys.hskMainnet &&
        chain.key != EvmChainRegistry.hskTestnetKey) {
      return BigInt.zero;
    }
    if (sender == null || recipient == null || gasLimit <= 0) {
      return BigInt.zero;
    }

    final Uint8List unsignedTransaction = await _buildUnsignedHashKeyFeeTx(
      client: client,
      chain: chain,
      sender: sender,
      recipient: recipient,
      amountBaseUnits: amountBaseUnits,
      tokenAddress: tokenAddress,
      transferData: transferData,
      gasPrice: gasPrice,
      gasLimit: gasLimit,
    );

    try {
      return await _callHashKeyL1Fee(
        client: client,
        unsignedTransaction: unsignedTransaction,
      );
    } catch (_) {
      try {
        return await _callHashKeyL1FeeUpperBound(
          client: client,
          unsignedTransactionSize: unsignedTransaction.length,
        );
      } catch (_) {
        return BigInt.zero;
      }
    }
  }

  Future<Uint8List> _buildUnsignedHashKeyFeeTx({
    required Web3Client client,
    required EvmChainConfig chain,
    required EthereumAddress sender,
    required EthereumAddress recipient,
    required BigInt amountBaseUnits,
    required String tokenAddress,
    required Uint8List? transferData,
    required EtherAmount gasPrice,
    required int gasLimit,
  }) async {
    final bool isTokenTransfer = tokenAddress.isNotEmpty;
    final int nonce = await client.getTransactionCount(
      sender,
      atBlock: const BlockNum.pending(),
    );
    final Transaction transaction = Transaction(
      from: sender,
      to: isTokenTransfer ? EthereumAddress.fromHex(tokenAddress) : recipient,
      value: EtherAmount.inWei(isTokenTransfer ? BigInt.zero : amountBaseUnits),
      data: isTokenTransfer ? transferData : Uint8List(0),
      gasPrice: gasPrice,
      maxGas: gasLimit,
      nonce: nonce,
    );
    return transaction.getUnsignedSerialized(chainId: chain.chainId);
  }

  Future<BigInt> _callHashKeyL1Fee({
    required Web3Client client,
    required Uint8List unsignedTransaction,
  }) async {
    final String data =
        _hashKeyL1FeeSelector +
        _encodeAbiBytes(unsignedTransaction).substring(2);
    final String response = await client.makeRPCCall<String>('eth_call', [
      <String, String>{'to': _hashKeyGasPriceOracleAddress, 'data': data},
      'latest',
    ]);
    return _parseHexQuantity(response);
  }

  Future<BigInt> _callHashKeyL1FeeUpperBound({
    required Web3Client client,
    required int unsignedTransactionSize,
  }) async {
    final String data =
        _hashKeyL1FeeUpperBoundSelector +
        unsignedTransactionSize.toRadixString(16).padLeft(64, '0');
    final String response = await client.makeRPCCall<String>('eth_call', [
      <String, String>{'to': _hashKeyGasPriceOracleAddress, 'data': data},
      'latest',
    ]);
    return _parseHexQuantity(response);
  }

  bool get _isValidSubmit {
    final BigInt amountBaseUnits = _currentAmountBaseUnits;
    return _hasValidTransferAsset &&
        _isValidAddress(_addressController.text.trim()) &&
        !_networkFeeLoading &&
        (!_requiresEstimatedNetworkFee ||
            _currentNetworkFeeBaseUnits > BigInt.zero) &&
        amountBaseUnits > BigInt.zero &&
        _currentReceiveAmountBaseUnits > BigInt.zero &&
        amountBaseUnits <= _maxWithdrawSendableBaseUnits;
  }

  bool get _shouldEstimateDynamicFee {
    if (!widget.enableDynamicFeeEstimation || _isSolanaNetwork) {
      return false;
    }
    if (!_canEstimateEvmNetworkFee) {
      return false;
    }
    if (_maxWithdrawAmountBaseUnits <= BigInt.zero) {
      return false;
    }
    final BigInt amount = _currentAmountBaseUnits;
    if (amount <= BigInt.zero || amount > _maxWithdrawAmountBaseUnits) {
      return false;
    }
    final String fromAddress = widget.walletAddress?.trim() ?? '';
    if (!EvmAccount.isValidAddress(fromAddress)) {
      return false;
    }
    return EvmAccount.isValidAddress(_addressController.text.trim());
  }

  bool _isValidAddress(String value) {
    if (_isSolanaNetwork) {
      return false;
    }
    return EvmAccount.isValidAddress(value);
  }

  bool get _hasValidTransferAsset {
    if (_asset.isNative) {
      return true;
    }
    if (_isSolanaNetwork) {
      return false;
    }
    return EvmAccount.isValidAddress(_asset.contractAddress?.trim() ?? '');
  }

  bool get _canEstimateEvmNetworkFee {
    if (_asset.isNative) {
      return true;
    }
    return EvmAccount.isValidAddress(_asset.contractAddress?.trim() ?? '');
  }

  Decimal _estimatedUsd(Decimal amount) {
    return amount * _asset.priceUsd;
  }

  int get _assetDecimals {
    final int decimals = _asset.decimals;
    if (decimals <= 0) {
      return _isSolanaNetwork ? 9 : _nativeTokenDecimals;
    }
    return decimals.clamp(0, _maxSupportedTokenDecimals);
  }

  int get _withdrawInputDecimalDigits {
    return _assetDecimals < dexAmountPrecisionDecimalDigits
        ? _assetDecimals
        : dexAmountPrecisionDecimalDigits;
  }

  BigInt get _currentAmountBaseUnits =>
      DexAmountUnits.parseAmountTextToBaseUnits(
        _amountController.text,
        decimals: _assetDecimals,
      ) ??
      BigInt.zero;

  Decimal get _currentAmount =>
      _baseUnitsToDecimal(_currentAmountBaseUnits, decimals: _assetDecimals);

  BigInt get _maxWithdrawAmountBaseUnits {
    final String rawBaseUnits = _asset.balanceBaseUnits?.trim() ?? '';
    if (RegExp(r'^\d+$').hasMatch(rawBaseUnits)) {
      return BigInt.parse(rawBaseUnits);
    }

    final Decimal displayBalance = _asset.balance;
    if (displayBalance <= Decimal.zero) {
      return BigInt.zero;
    }
    return DexAmountUnits.decimalToBaseUnits(
          displayBalance,
          decimals: _assetDecimals,
          allowTruncate: true,
        ) ??
        BigInt.zero;
  }

  BigInt get _defaultNetworkFeeBaseUnits {
    if (_isSolanaNetwork) {
      return BigInt.from(_solanaFixedFeeLamports);
    }
    return BigInt.zero;
  }

  BigInt get _currentNetworkFeeBaseUnits {
    return _networkFeeBaseUnits > BigInt.zero
        ? _networkFeeBaseUnits
        : _defaultNetworkFeeBaseUnits;
  }

  BigInt get _currentTotalNetworkFeeBaseUnits {
    return _currentNetworkFeeBaseUnits + _hashKeyMaxFeeReserveBaseUnits;
  }

  BigInt get _hashKeyMaxFeeReserveBaseUnits {
    if (!_asset.isNative ||
        _asset.chainKey != DexAssetChainKeys.hskMainnet ||
        !_usesMaxAmount) {
      return BigInt.zero;
    }
    return _hashKeyMaxFeeReserveUnitBaseUnits;
  }

  BigInt get _hashKeyMaxFeeReserveUnitBaseUnits {
    final int hiddenDecimalDigits =
        _assetDecimals - dexAmountPrecisionDecimalDigits;
    if (hiddenDecimalDigits < 0) {
      return BigInt.zero;
    }
    return BigInt.from(_hashKeyMaxFeeReserveUnits) *
        BigInt.from(10).pow(hiddenDecimalDigits);
  }

  BigInt get _currentReceiveAmountBaseUnits {
    if (!_asset.isNative) {
      return _currentAmountBaseUnits;
    }
    final BigInt amount = _currentAmountBaseUnits;
    final BigInt fee =
        _currentTotalNetworkFeeBaseUnits + _maxNativeFeeSafetyBaseUnits;
    if (amount <= fee) {
      return BigInt.zero;
    }
    return _floorBaseUnitsToReceivePrecision(amount - fee);
  }

  String get _currentReceiveAmountText {
    final BigInt amount = _currentReceiveAmountBaseUnits;
    if (!_asset.isNative) {
      return _formatBaseUnitsAsAmountText(amount, decimals: _assetDecimals);
    }
    return _formatBaseUnitsAsDisplayText(amount, decimals: _assetDecimals);
  }

  BigInt get _currentTransferAmountBaseUnits {
    if (!_asset.isNative) {
      return _currentAmountBaseUnits;
    }
    return _currentReceiveAmountBaseUnits;
  }

  BigInt get _maxWithdrawSendableBaseUnits {
    if (!_asset.isNative) {
      return _maxWithdrawAmountBaseUnits;
    }
    final BigInt maxAmount = _maxWithdrawAmountBaseUnits;
    final BigInt fee = _currentNetworkFeeBaseUnits;
    if (maxAmount <= fee) {
      return BigInt.zero;
    }
    return maxAmount;
  }

  BigInt get _maxNativeFeeSafetyBaseUnits {
    if (!_asset.isNative ||
        _isSolanaNetwork ||
        _currentNetworkFeeBaseUnits <= BigInt.zero ||
        !_usesMaxAmount) {
      return BigInt.zero;
    }
    return _displayPrecisionUnitBaseUnits;
  }

  bool get _usesMaxAmount {
    final BigInt maxAmount = _maxWithdrawAmountBaseUnits;
    if (maxAmount <= BigInt.zero) {
      return false;
    }
    final BigInt triggerAmount =
        _asset.isNative && _asset.chainKey == DexAssetChainKeys.hskMainnet
        ? maxAmount - _hashKeyMaxFeeReserveUnitBaseUnits
        : _floorBaseUnitsToDisplayPrecision(maxAmount);
    final BigInt effectiveTrigger = triggerAmount > BigInt.zero
        ? triggerAmount
        : maxAmount;
    return _currentAmountBaseUnits >= effectiveTrigger;
  }

  bool get _usesHashKeyMaxPrecision {
    return _asset.isNative &&
        _asset.chainKey == DexAssetChainKeys.hskMainnet &&
        _usesMaxAmount;
  }

  bool get _requiresEstimatedNetworkFee {
    return widget.enableDynamicFeeEstimation &&
        _canEstimateEvmNetworkFee &&
        !_isSolanaNetwork;
  }

  bool get _isSolanaNetwork {
    return DexAssetChainKeys.isSolana(_asset.chainKey);
  }

  String get _networkLabel {
    if (_isSolanaNetwork) {
      return 'Solana';
    }
    final EvmChainConfig chain = EvmChainRegistry.resolve(_asset.chainKey);
    if (chain.key == DexAssetChainKeys.hskMainnet) {
      return 'HashKey';
    }
    return chain.displayName;
  }

  String get _feeSymbol {
    if (_isSolanaNetwork) {
      return _asset.symbol;
    }
    return EvmChainRegistry.resolve(_asset.chainKey).nativeSymbol;
  }

  int get _feeDecimals {
    if (_isSolanaNetwork) {
      return _assetDecimals;
    }
    return _nativeTokenDecimals;
  }

  String get _addressHintText {
    if (_isSolanaNetwork) {
      return context.dexL10n.enterSolanaAddress;
    }
    final EvmChainConfig chain = EvmChainRegistry.resolve(_asset.chainKey);
    if (chain.key == DexAssetChainKeys.hskMainnet) {
      return context.dexL10n.enterHashKeyAddress;
    }
    return context.dexL10n.enterChainAddress(chain.displayName);
  }

  String get _confirmWarningText {
    return context.dexL10n.onlyUseNetworkForWithdrawal(_networkLabel);
  }

  Map<String, dynamic> get _withdrawChainSpecific {
    if (!_requiresEstimatedNetworkFee) {
      return const <String, dynamic>{};
    }
    final BigInt? gasPriceWei = _networkGasPriceWei;
    final int? gasLimit = _networkGasLimit;
    if (gasPriceWei == null ||
        gasPriceWei <= BigInt.zero ||
        gasLimit == null ||
        gasLimit <= 0) {
      return const <String, dynamic>{};
    }
    return <String, dynamic>{
      'gas_price_wei': gasPriceWei.toString(),
      'gas_limit': gasLimit.toString(),
    };
  }

  String? _submissionValidationError() {
    if (widget.assets.isEmpty) {
      return context.dexL10n.noAssetAvailableForWithdraw;
    }
    if (!_hasValidTransferAsset) {
      return context.dexL10n.withdrawServiceUnavailable;
    }
    if (!_isValidAddress(_addressController.text.trim())) {
      return context.dexL10n.enterValidRecipientAddress(_networkLabel);
    }
    final BigInt amountBaseUnits = _currentAmountBaseUnits;
    if (amountBaseUnits <= BigInt.zero) {
      return context.dexL10n.enterValidAmount;
    }
    if (_requiresEstimatedNetworkFee &&
        _currentNetworkFeeBaseUnits <= BigInt.zero) {
      return context.dexL10n.enterValidAmount;
    }
    if (_currentReceiveAmountBaseUnits <= BigInt.zero) {
      return context.dexL10n.enterValidAmount;
    }
    if (amountBaseUnits > _maxWithdrawSendableBaseUnits) {
      return context.dexL10n.amountExceedsBalance;
    }
    return null;
  }

  String _formatBaseUnitsAsAmountText(BigInt value, {required int decimals}) {
    return DexAmountUnits.baseUnitsToText(value, decimals: decimals);
  }

  String _formatBaseUnitsAsDisplayText(BigInt value, {required int decimals}) {
    return DexAmountUnits.baseUnitsToText(
      _floorBaseUnitsToDisplayPrecision(value),
      decimals: decimals,
    );
  }

  String _formatBaseUnitsAsFeeDisplayText(
    BigInt value, {
    required int decimals,
  }) {
    return _formatFeeBaseUnitsText(value, decimals: decimals);
  }

  BigInt _floorBaseUnitsToDisplayPrecision(BigInt value) {
    final BigInt precisionUnit = _displayPrecisionUnitBaseUnits;
    if (precisionUnit == BigInt.one || value == BigInt.zero) {
      return value;
    }
    return (value ~/ precisionUnit) * precisionUnit;
  }

  BigInt _floorBaseUnitsToMaxPrecision(BigInt value) {
    return _floorBaseUnitsToDecimalDigits(
      value,
      decimalDigits: _withdrawInputDecimalDigits,
    );
  }

  BigInt _floorBaseUnitsToReceivePrecision(BigInt value) {
    if (_usesHashKeyMaxPrecision) {
      return _floorBaseUnitsToDecimalDigits(
        value,
        decimalDigits: dexAmountPrecisionDecimalDigits,
      );
    }
    return _floorBaseUnitsToDisplayPrecision(value);
  }

  BigInt _floorBaseUnitsToDecimalDigits(
    BigInt value, {
    required int decimalDigits,
  }) {
    final int hiddenDecimalDigits = _assetDecimals - decimalDigits;
    if (hiddenDecimalDigits <= 0 || value == BigInt.zero) {
      return value;
    }
    final BigInt precisionUnit = BigInt.from(10).pow(hiddenDecimalDigits);
    return (value ~/ precisionUnit) * precisionUnit;
  }

  BigInt get _displayPrecisionUnitBaseUnits {
    return _displayPrecisionUnitBaseUnitsFor(_assetDecimals);
  }

  BigInt _displayPrecisionUnitBaseUnitsFor(int decimals) {
    final int hiddenDecimalDigits = decimals - dexAmountPrecisionDecimalDigits;
    if (hiddenDecimalDigits <= 0) {
      return BigInt.one;
    }
    return BigInt.from(10).pow(hiddenDecimalDigits);
  }

  Decimal _baseUnitsToDecimal(BigInt value, {required int decimals}) {
    return DexAmountUnits.baseUnitsToDecimal(value, decimals: decimals);
  }
}

String _formatFeeBaseUnitsText(BigInt value, {required int decimals}) {
  return DexAmountUnits.baseUnitsToText(
    _ceilFeeBaseUnitsToDisplayPrecision(value, decimals: decimals),
    decimals: decimals,
  );
}

BigInt _ceilFeeBaseUnitsToDisplayPrecision(
  BigInt value, {
  required int decimals,
}) {
  final BigInt precisionUnit = _feeDisplayPrecisionUnitBaseUnitsFor(decimals);
  if (precisionUnit == BigInt.one || value == BigInt.zero) {
    return value;
  }
  return ((value + precisionUnit - BigInt.one) ~/ precisionUnit) *
      precisionUnit;
}

BigInt _feeDisplayPrecisionUnitBaseUnitsFor(int decimals) {
  final int hiddenDecimalDigits = decimals - dexAmountPrecisionDecimalDigits;
  if (hiddenDecimalDigits <= 0) {
    return BigInt.one;
  }
  return BigInt.from(10).pow(hiddenDecimalDigits);
}

Uint8List _encodeErc20TransferData({
  required EthereumAddress recipient,
  required BigInt amount,
}) {
  final DeployedContract contract = DeployedContract(
    ContractAbi.fromJson(_erc20TransferAbi, 'ERC20'),
    EthereumAddress.fromHex('0x0000000000000000000000000000000000000000'),
  );
  final ContractFunction transfer = contract.function('transfer');
  return transfer.encodeCall(<dynamic>[recipient, amount]);
}

BigInt _parseHexQuantity(String value) {
  final BigInt? result = _tryParseHexQuantity(value);
  if (result == null) {
    throw FormatException('Invalid hex quantity: $value');
  }
  return result;
}

BigInt? _tryParseHexQuantity(Object? value) {
  if (value == null) {
    return null;
  }
  if (value is BigInt) {
    return value;
  }
  if (value is int) {
    return BigInt.from(value);
  }
  if (value is! String) {
    return null;
  }
  final String normalized = value.trim().toLowerCase();
  final String hex = normalized.startsWith('0x')
      ? normalized.substring(2)
      : normalized;
  if (hex.isEmpty) {
    return BigInt.zero;
  }
  return BigInt.tryParse(hex, radix: 16);
}

String _encodeAbiBytes(Uint8List value) {
  final int paddedLength = ((value.length + 31) ~/ 32) * 32;
  final String offset = BigInt.from(32).toRadixString(16).padLeft(64, '0');
  final String length = value.length.toRadixString(16).padLeft(64, '0');
  final String bytes = bytesToHex(
    value,
    include0x: false,
    padToEvenLength: true,
  );
  final String paddedBytes = bytes.padRight(paddedLength * 2, '0');
  return '0x$offset$length$paddedBytes';
}

String _shortAddress(String value) {
  final String trimmed = value.trim();
  if (trimmed.length <= 14) {
    return trimmed;
  }
  return '${trimmed.substring(0, 6)}...${trimmed.substring(trimmed.length - 6)}';
}

String? _explorerTransactionUrl(String chainKey, String txHash) {
  final String normalized = chainKey.trim().toLowerCase();
  if (normalized == EvmChainRegistry.hskMainnetKey) {
    return 'https://hashkey.blockscout.com/tx/$txHash';
  }
  return null;
}

@visibleForTesting
DexWithdrawReceiptSnapshot dexWithdrawReceiptSnapshotFromJson(
  Map<String, dynamic> receipt,
) {
  return DexWithdrawReceiptSnapshot(
    status: _receiptStatusFromJson(receipt['status']),
    actualFeeWei: _receiptActualFeeWei(receipt),
  );
}

DexWithdrawReceiptStatus _receiptStatusFromJson(Object? value) {
  if (value == null) {
    return DexWithdrawReceiptStatus.pending;
  }
  if (value is bool) {
    return value
        ? DexWithdrawReceiptStatus.success
        : DexWithdrawReceiptStatus.failure;
  }
  if (value is int) {
    if (value == 1) {
      return DexWithdrawReceiptStatus.success;
    }
    if (value == 0) {
      return DexWithdrawReceiptStatus.failure;
    }
    return DexWithdrawReceiptStatus.pending;
  }
  if (value is String) {
    final String normalized = value.trim().toLowerCase();
    if (normalized == '0x1' || normalized == '1' || normalized == 'true') {
      return DexWithdrawReceiptStatus.success;
    }
    if (normalized == '0x0' || normalized == '0' || normalized == 'false') {
      return DexWithdrawReceiptStatus.failure;
    }
  }
  return DexWithdrawReceiptStatus.pending;
}

BigInt? _receiptActualFeeWei(Map<String, dynamic> receipt) {
  final BigInt? gasUsed = _tryParseHexQuantity(receipt['gasUsed']);
  final BigInt? gasPrice =
      _tryParseHexQuantity(receipt['effectiveGasPrice']) ??
      _tryParseHexQuantity(receipt['gasPrice']);
  if (gasUsed == null || gasPrice == null) {
    return null;
  }
  final BigInt l1Fee = _tryParseHexQuantity(receipt['l1Fee']) ?? BigInt.zero;
  return gasUsed * gasPrice + l1Fee;
}

class DexWithdrawResultPage extends StatefulWidget {
  const DexWithdrawResultPage({
    required this.request,
    required this.networkLabel,
    required this.txHash,
    required this.transferAmountText,
    required this.transferAmountUnit,
    required this.feeText,
    required this.feeUnit,
    required this.feeDecimals,
    this.receiptPoller,
    super.key,
  });

  final DexWithdrawRequest request;
  final String networkLabel;
  final String txHash;
  final String transferAmountText;
  final String transferAmountUnit;
  final String feeText;
  final String feeUnit;
  final int feeDecimals;
  final DexWithdrawReceiptPoller? receiptPoller;

  @override
  State<DexWithdrawResultPage> createState() => _DexWithdrawResultPageState();
}

class _DexWithdrawResultPageState extends State<DexWithdrawResultPage> {
  static const Duration _pollInterval = Duration(seconds: 3);

  DexWithdrawReceiptStatus _status = DexWithdrawReceiptStatus.pending;
  late String _feeText;
  Timer? _timer;
  bool _polling = false;

  @override
  void initState() {
    super.initState();
    _feeText = widget.feeText;
    unawaited(_pollReceipt());
    _timer = Timer.periodic(_pollInterval, (_) {
      if (_status == DexWithdrawReceiptStatus.pending) {
        unawaited(_pollReceipt());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    final Color statusColor = switch (_status) {
      DexWithdrawReceiptStatus.pending => const Color(0xFF70707B),
      DexWithdrawReceiptStatus.success => const Color(0xFF12B76A),
      DexWithdrawReceiptStatus.failure => const Color(0xFFE5484D),
    };
    final IconData statusIcon = switch (_status) {
      DexWithdrawReceiptStatus.pending => Icons.hourglass_top_rounded,
      DexWithdrawReceiptStatus.success => Icons.check_rounded,
      DexWithdrawReceiptStatus.failure => Icons.close_rounded,
    };
    final String title = switch (_status) {
      DexWithdrawReceiptStatus.pending => l10n.withdrawResultPendingTitle,
      DexWithdrawReceiptStatus.success => l10n.withdrawResultSuccessTitle,
      DexWithdrawReceiptStatus.failure => l10n.withdrawResultFailedTitle,
    };
    final String description = switch (_status) {
      DexWithdrawReceiptStatus.pending => l10n.withdrawResultPendingDescription,
      DexWithdrawReceiptStatus.success => l10n.withdrawResultSuccessDescription,
      DexWithdrawReceiptStatus.failure => l10n.withdrawResultFailedDescription,
    };
    final String? explorerUrl = _explorerTransactionUrl(
      widget.request.chainKey,
      widget.txHash,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DexBackAppBar(title: l10n.transferResult),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                child: ListView(
                  children: <Widget>[
                    const SizedBox(height: 20),
                    Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: _status == DexWithdrawReceiptStatus.pending
                              ? SizedBox(
                                  width: 26,
                                  height: 26,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.6,
                                    color: statusColor,
                                  ),
                                )
                              : Icon(statusIcon, color: statusColor, size: 36),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: _DexWithdrawPageState._textColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: _DexWithdrawPageState._subTextColor,
                      ),
                    ),
                    const SizedBox(height: 30),
                    _WithdrawResultDetailsCard(
                      rows: <Widget>[
                        _WithdrawResultDetailRow(
                          label: l10n.withdrawalAmount,
                          value:
                              '${widget.transferAmountText} '
                              '${widget.transferAmountUnit}',
                        ),
                        _WithdrawResultDetailRow(
                          label: l10n.network,
                          value: widget.networkLabel,
                        ),
                        _WithdrawResultDetailRow(
                          label: l10n.networkFee,
                          value: '$_feeText ${widget.feeUnit}',
                        ),
                        _WithdrawResultDetailRow(
                          label: l10n.recipient,
                          value: _shortAddress(widget.request.toAddress),
                          copyValue: widget.request.toAddress,
                        ),
                        _WithdrawResultDetailRow(
                          label: l10n.transactionHash,
                          value: _shortAddress(widget.txHash),
                          copyValue: widget.txHash,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (explorerUrl != null) ...<Widget>[
                OutlinedButton(
                  onPressed: () => _openExplorer(explorerUrl),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    foregroundColor: _DexWithdrawPageState._textColor,
                    side: const BorderSide(
                      color: _DexWithdrawPageState._borderColor,
                    ),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(l10n.viewOnExplorer),
                ),
                const SizedBox(height: 12),
              ],
              ElevatedButton(
                onPressed: () => Navigator.of(context).maybePop(),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  backgroundColor: DexColors.buttonPrimaryBackground,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                child: Text(l10n.done),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pollReceipt() async {
    if (_polling || _status != DexWithdrawReceiptStatus.pending) {
      return;
    }
    if (widget.txHash.trim().isEmpty ||
        DexAssetChainKeys.isSolana(widget.request.chainKey)) {
      return;
    }

    _polling = true;
    try {
      final EvmChainConfig chain = EvmChainRegistry.resolve(
        widget.request.chainKey,
      );
      final DexWithdrawReceiptSnapshot snapshot =
          await (widget.receiptPoller ?? _defaultReceiptPoller)(
            chain: chain,
            txHash: widget.txHash,
          );
      if (!mounted || snapshot.status == DexWithdrawReceiptStatus.pending) {
        return;
      }
      setState(() {
        _status = snapshot.status;
        final BigInt? actualFeeWei = snapshot.actualFeeWei;
        if (actualFeeWei != null) {
          _feeText = _formatFeeBaseUnitsText(
            actualFeeWei,
            decimals: widget.feeDecimals,
          );
        }
      });
      _timer?.cancel();
    } catch (_) {
      // Keep the submitted state and retry on the next poll tick.
    } finally {
      _polling = false;
    }
  }

  Future<DexWithdrawReceiptSnapshot> _defaultReceiptPoller({
    required EvmChainConfig chain,
    required String txHash,
  }) async {
    final http.Client httpClient = http.Client();
    try {
      final Uri rpcUri = Uri.parse(chain.rpcUrl);
      final http.Response response = await httpClient.post(
        rpcUri,
        headers: const <String, String>{'content-type': 'application/json'},
        body: jsonEncode(<String, Object?>{
          'jsonrpc': '2.0',
          'id': 1,
          'method': 'eth_getTransactionReceipt',
          'params': <String>[txHash],
        }),
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw http.ClientException(
          'receipt request failed with status ${response.statusCode}',
          rpcUri,
        );
      }
      final Object? decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Invalid receipt response.');
      }
      if (decoded['error'] != null) {
        throw StateError('Receipt request failed.');
      }
      final Object? result = decoded['result'];
      if (result == null) {
        return const DexWithdrawReceiptSnapshot(
          status: DexWithdrawReceiptStatus.pending,
        );
      }
      if (result is! Map<String, dynamic>) {
        throw const FormatException('Invalid receipt payload.');
      }
      return dexWithdrawReceiptSnapshotFromJson(result);
    } finally {
      httpClient.close();
    }
  }

  void _openExplorer(String url) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return _WithdrawExplorerPage(url: url);
        },
      ),
    );
  }
}

class _WithdrawResultDetailsCard extends StatelessWidget {
  const _WithdrawResultDetailsCard({required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE4E4E7)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        child: Column(
          children: <Widget>[
            for (int index = 0; index < rows.length; index++) ...<Widget>[
              if (index > 0) const Divider(height: 1, color: Color(0xFFEDEDF0)),
              rows[index],
            ],
          ],
        ),
      ),
    );
  }
}

class _WithdrawResultDetailRow extends StatelessWidget {
  const _WithdrawResultDetailRow({
    required this.label,
    required this.value,
    this.copyValue,
  });

  static const double _labelColumnWidth = 136;
  static const double _columnSpacing = 28;

  final String label;
  final String value;
  final String? copyValue;

  @override
  Widget build(BuildContext context) {
    final String? resolvedCopyValue = copyValue?.trim();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: _labelColumnWidth,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                color: _DexWithdrawPageState._subTextColor,
              ),
            ),
          ),
          const SizedBox(width: _columnSpacing),
          Expanded(
            child: Row(
              children: <Widget>[
                Flexible(
                  fit: FlexFit.loose,
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: _DexWithdrawPageState._textColor,
                    ),
                  ),
                ),
                if (resolvedCopyValue != null &&
                    resolvedCopyValue.isNotEmpty) ...<Widget>[
                  const SizedBox(width: 6),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _copy(context, resolvedCopyValue),
                    child: const SizedBox(
                      width: 24,
                      height: 30,
                      child: Icon(
                        Icons.copy_rounded,
                        size: 16,
                        color: _DexWithdrawPageState._subTextColor,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _copy(BuildContext context, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) {
      return;
    }
    DexToast.show(context, context.dexL10n.copied);
  }
}

class _WithdrawExplorerPage extends StatefulWidget {
  const _WithdrawExplorerPage({required this.url});

  final String url;

  @override
  State<_WithdrawExplorerPage> createState() => _WithdrawExplorerPageState();
}

class _WithdrawExplorerPageState extends State<_WithdrawExplorerPage> {
  double _progress = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DexBackAppBar(title: context.dexL10n.transactionDetails),
      body: Column(
        children: <Widget>[
          if (_progress < 1)
            LinearProgressIndicator(
              value: _progress,
              minHeight: 2,
              backgroundColor: Colors.grey.shade200,
            ),
          Expanded(
            child: InAppWebView(
              initialUrlRequest: URLRequest(url: WebUri(widget.url)),
              initialSettings: InAppWebViewSettings(
                javaScriptEnabled: true,
                transparentBackground: false,
              ),
              onLoadStart: _onLoadStart,
              onLoadStop: _onLoadStop,
              onProgressChanged: _onProgressChanged,
            ),
          ),
        ],
      ),
    );
  }

  void _onLoadStart(InAppWebViewController controller, WebUri? uri) {
    if (!mounted) {
      return;
    }
    setState(() {
      _progress = 0;
    });
  }

  void _onLoadStop(InAppWebViewController controller, WebUri? uri) {
    if (!mounted) {
      return;
    }
    setState(() {
      _progress = 1;
    });
  }

  void _onProgressChanged(InAppWebViewController controller, int progress) {
    if (!mounted) {
      return;
    }
    setState(() {
      _progress = progress.clamp(0, 100) / 100;
    });
  }
}

const String _erc20TransferAbi = '''
[
  {
    "constant": false,
    "inputs": [
      {"name": "recipient", "type": "address"},
      {"name": "amount", "type": "uint256"}
    ],
    "name": "transfer",
    "outputs": [{"name": "", "type": "bool"}],
    "stateMutability": "nonpayable",
    "type": "function"
  }
]
''';

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: _DexWithdrawPageState._textColor,
      ),
    );
  }
}

class _AddressInput extends StatelessWidget {
  const _AddressInput({
    required this.controller,
    required this.onPaste,
    required this.hintText,
  });

  final TextEditingController controller;
  final VoidCallback onPaste;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: TextFormField(
        controller: controller,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: _DexWithdrawPageState._textColor,
        ),
        keyboardType: TextInputType.text,
        cursorColor: _DexWithdrawPageState._textColor,
        textAlignVertical: TextAlignVertical.center,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.deny(RegExp(r'\s')),
          FilteringTextInputFormatter.allow(RegExp(r'[0-9a-zA-Z]')),
          LengthLimitingTextInputFormatter(120),
        ],
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 14,
            color: _DexWithdrawPageState._hintColor,
          ),
          filled: true,
          fillColor: _DexWithdrawPageState._inputBackground,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 0,
          ),
          suffixIconConstraints: const BoxConstraints(minWidth: 64),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const SizedBox(width: 6),
              IconButton(
                onPressed: onPaste,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                hoverColor: Colors.transparent,
                icon: const Icon(
                  Icons.content_paste,
                  size: 18,
                  color: _DexWithdrawPageState._subTextColor,
                ),
              ),
            ],
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: _DexWithdrawPageState._borderColor,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: _DexWithdrawPageState._textColor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class _AmountInput extends StatelessWidget {
  const _AmountInput({
    required this.controller,
    required this.symbol,
    required this.onMaxPressed,
    required this.maxDecimalDigits,
  });

  final TextEditingController controller;
  final String symbol;
  final VoidCallback onMaxPressed;
  final int maxDecimalDigits;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: TextFormField(
        controller: controller,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: _DexWithdrawPageState._textColor,
        ),
        cursorColor: _DexWithdrawPageState._textColor,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textAlignVertical: TextAlignVertical.center,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
          _WithdrawDecimalInputFormatter(maxDecimalDigits: maxDecimalDigits),
        ],
        decoration: InputDecoration(
          hintText: '0.00',
          hintStyle: const TextStyle(
            fontSize: 14,
            color: _DexWithdrawPageState._hintColor,
          ),
          filled: true,
          fillColor: _DexWithdrawPageState._inputBackground,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 0,
          ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  symbol,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: _DexWithdrawPageState._hintColor,
                  ),
                ),
                const SizedBox(width: 14),
                const SizedBox(
                  height: 18,
                  child: VerticalDivider(
                    thickness: 0.5,
                    width: 1,
                    color: _DexWithdrawPageState._borderColor,
                  ),
                ),
                const SizedBox(width: 14),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onMaxPressed,
                  child: Text(
                    context.dexL10n.max,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: _DexWithdrawPageState._subTextColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: _DexWithdrawPageState._borderColor,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: _DexWithdrawPageState._textColor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class _WithdrawBottomSheet extends StatelessWidget {
  const _WithdrawBottomSheet({
    required this.feeText,
    required this.feeUnit,
    required this.feeLoading,
    required this.amountText,
    required this.amountUnit,
    required this.enabled,
    required this.submitting,
    required this.onSubmit,
  });

  final String feeText;
  final String feeUnit;
  final bool feeLoading;
  final String amountText;
  final String amountUnit;
  final bool enabled;
  final bool submitting;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return Container(
      color: Colors.white,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Divider(
              height: 1,
              thickness: 0.5,
              color: _DexWithdrawPageState._borderColor,
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              constraints: const BoxConstraints(minHeight: 52),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _OrderRow(
                    title: l10n.networkFee,
                    value: feeLoading ? l10n.estimating : '$feeText $feeUnit',
                  ),
                  const SizedBox(height: 8),
                  _OrderRow(
                    title: l10n.amountReceived,
                    value: '$amountText $amountUnit',
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: enabled ? onSubmit : null,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    backgroundColor: DexColors.buttonPrimaryBackground,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: DexColors.buttonDisabledBackground,
                    disabledForegroundColor: const Color(0xFF999999),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(submitting ? l10n.submitting : l10n.submit),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: _DexWithdrawPageState._subTextColor,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: _DexWithdrawPageState._textColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WithdrawConfirmSheet extends StatelessWidget {
  const _WithdrawConfirmSheet({
    required this.networkLabel,
    required this.warningText,
    required this.address,
    required this.withdrawAmountText,
    required this.feeText,
    required this.feeUnit,
    required this.receiveAmountText,
    required this.amountUnit,
    required this.onConfirm,
  });

  final String networkLabel;
  final String warningText;
  final String address;
  final String withdrawAmountText;
  final String feeText;
  final String feeUnit;
  final String receiveAmountText;
  final String amountUnit;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.dexL10n;
    return Stack(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.only(bottom: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 24, bottom: 24),
                child: Center(
                  child: Text(
                    l10n.withdraw,
                    style: TextStyle(
                      fontSize: 20,
                      height: 30 / 20,
                      fontWeight: FontWeight.w700,
                      color: _DexWithdrawPageState._textColor,
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: _DexWithdrawPageState._warnBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.fromLTRB(16, 12, 10, 12),
                child: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: _DexWithdrawPageState._subTextColor,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        warningText,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 18 / 12,
                          fontWeight: FontWeight.w400,
                          color: _DexWithdrawPageState._subTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _PaddedOrderRow(title: l10n.network, value: networkLabel),
              const SizedBox(height: 16),
              _MultiOrderRow(title: l10n.address, value: address),
              const SizedBox(height: 16),
              _PaddedOrderRow(
                title: l10n.withdrawalAmount,
                value: '$withdrawAmountText $amountUnit',
              ),
              const SizedBox(height: 16),
              _PaddedOrderRow(
                title: l10n.networkFee,
                value: '$feeText $feeUnit',
              ),
              const SizedBox(height: 16),
              _PaddedOrderRow(
                title: l10n.amountReceived,
                value: '$receiveAmountText $amountUnit',
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      backgroundColor: DexColors.buttonPrimaryBackground,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(l10n.confirm),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: const SizedBox(
              width: 60,
              height: 60,
              child: Center(
                child: Icon(
                  Icons.close_rounded,
                  size: 24,
                  color: _DexWithdrawPageState._subTextColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PaddedOrderRow extends StatelessWidget {
  const _PaddedOrderRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: _OrderRow(title: title, value: value),
    );
  }
}

class _MultiOrderRow extends StatelessWidget {
  const _MultiOrderRow({required this.title, required this.value});

  static const double _maxValueWidth = 230;
  static const int _highlightLength = 6;

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: _DexWithdrawPageState._subTextColor,
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Align(
              alignment: Alignment.centerRight,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxValueWidth),
                child: _AddressValueText(
                  value,
                  textAlign: TextAlign.right,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressValueText extends StatelessWidget {
  const _AddressValueText(
    this.value, {
    required this.textAlign,
    required this.maxLines,
    required this.overflow,
  });

  final String value;
  final TextAlign textAlign;
  final int maxLines;
  final TextOverflow overflow;

  @override
  Widget build(BuildContext context) {
    const TextStyle baseStyle = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: _DexWithdrawPageState._textColor,
    );
    const TextStyle highlightStyle = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: _DexWithdrawPageState._textColor,
    );

    return RichText(
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      text: TextSpan(
        style: baseStyle,
        children: _buildAddressSpans(
          value: value,
          baseStyle: baseStyle,
          highlightStyle: highlightStyle,
        ),
      ),
    );
  }

  static List<InlineSpan> _buildAddressSpans({
    required String value,
    required TextStyle baseStyle,
    required TextStyle highlightStyle,
  }) {
    const int length = _MultiOrderRow._highlightLength;
    if (value.length <= length * 2) {
      return <InlineSpan>[TextSpan(text: value, style: highlightStyle)];
    }

    return <InlineSpan>[
      TextSpan(text: value.substring(0, length), style: highlightStyle),
      TextSpan(
        text: value.substring(length, value.length - length),
        style: baseStyle,
      ),
      TextSpan(
        text: value.substring(value.length - length),
        style: highlightStyle,
      ),
    ];
  }
}

class _WithdrawDecimalInputFormatter extends TextInputFormatter {
  const _WithdrawDecimalInputFormatter({this.maxDecimalDigits = 6});

  final int maxDecimalDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    if (text == '.' && oldValue.text.isEmpty) {
      return const TextEditingValue(
        text: '0.',
        selection: TextSelection.collapsed(offset: 2),
      );
    }

    if (text.split('.').length > 2) {
      return oldValue;
    }

    if (text.contains('.')) {
      final List<String> parts = text.split('.');
      if (parts[1].length > maxDecimalDigits) {
        text = '${parts[0]}.${parts[1].substring(0, maxDecimalDigits)}';
        return TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: text.length),
        );
      }
    }

    if (text.startsWith('0') && text.length > 1 && text[1] != '.') {
      text = text.replaceFirst(RegExp(r'^0+'), '');
      if (text.isEmpty) {
        text = '0';
      }
      return TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }

    return newValue;
  }
}
