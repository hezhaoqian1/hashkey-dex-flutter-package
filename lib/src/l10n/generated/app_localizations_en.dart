// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loading => 'Loading...';

  @override
  String get retry => 'Retry';

  @override
  String get refresh => 'Refresh';

  @override
  String get home => 'DApp';

  @override
  String get wallet => 'Wallet';

  @override
  String get copy => 'Copy';

  @override
  String get contactCustomerService => 'Contact Support';

  @override
  String contactCustomerServiceDescription(Object email) {
    return 'If you need to report an issue, email us at $email. To help us investigate, include your wallet address, transaction hash, screenshots, and a brief description. Never share your private key or recovery phrase with anyone.';
  }

  @override
  String get copySupportEmail => 'Copy Email';

  @override
  String get supportEmailCopied => 'Email copied.';

  @override
  String get continueAction => 'Continue';

  @override
  String get back => 'Back';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get submit => 'Submit';

  @override
  String get submitting => 'Submitting...';

  @override
  String get createWallet => 'Create Wallet';

  @override
  String get importWallet => 'Import Wallet';

  @override
  String get deposit => 'Deposit';

  @override
  String get withdraw => 'Transfer';

  @override
  String get name => 'Name';

  @override
  String get amount => 'Amount';

  @override
  String get network => 'Network';

  @override
  String get address => 'Address';

  @override
  String get balance => 'Balance';

  @override
  String get max => 'MAX';

  @override
  String get walletSettings => 'Wallet Settings';

  @override
  String get security => 'Security';

  @override
  String get exportRecoveryPhrase => 'Export Recovery Phrase';

  @override
  String get deleteWallet => 'Delete Wallet';

  @override
  String get deleteWalletConfirmTitle => 'Delete this wallet?';

  @override
  String get deleteWalletConfirmDescription =>
      'This removes the local wallet account and login session from this device. Make sure you have backed up your recovery phrase before continuing.';

  @override
  String get confirmDeleteWallet => 'Confirm Delete';

  @override
  String get recoveryPhrase => 'Recovery Phrase';

  @override
  String get mnemonic12Words => 'Mnemonic (12 words)';

  @override
  String get walletAddressUnavailable => 'Wallet address unavailable';

  @override
  String get addressCopied => 'Address copied.';

  @override
  String get recoveryPhraseCopied => 'Recovery phrase copied.';

  @override
  String get mnemonicCopied => 'Mnemonic copied.';

  @override
  String get walletImported => 'Wallet imported.';

  @override
  String get walletOnboardingTitle => 'One wallet for Web3';

  @override
  String get walletOnboardingSubtitle => 'Wallet · Trading · NFT · Earn · DApp';

  @override
  String get walletAgreementPrefix => 'Agree to ';

  @override
  String get walletAgreementUserAgreement => 'User Agreement';

  @override
  String get walletAgreementAnd => ' and ';

  @override
  String get walletAgreementPrivacyPolicy => 'Privacy Policy';

  @override
  String get walletAgreementSuffix => '';

  @override
  String get walletAgreementRequired =>
      'Please read and agree to the User Agreement and Privacy Policy first.';

  @override
  String get saveFailedRetry => 'Save failed. Please retry.';

  @override
  String get importFailedRetry => 'Import failed. Please retry.';

  @override
  String get failedLoadAssets => 'Failed to load assets.';

  @override
  String get failedLoadMnemonicRetry =>
      'Failed to load mnemonic. Please retry.';

  @override
  String get authenticateToRevealMnemonic =>
      'Verify with your device lock to reveal your recovery phrase.';

  @override
  String get verifyToCreateWallet =>
      'Verify with your device lock to create this wallet.';

  @override
  String get verifyToImportWallet =>
      'Verify with your device lock to import this wallet.';

  @override
  String get verifyToDeleteWallet =>
      'Verify with your device lock to delete this wallet.';

  @override
  String get verifyToTransfer =>
      'Verify with your device lock to authorize this transfer.';

  @override
  String get verifyToSignDappMessage =>
      'Verify with your device lock to sign this DApp message.';

  @override
  String get verifyToSendDappTransaction =>
      'Verify with your device lock to send this DApp transaction.';

  @override
  String get biometricAuthCanceled => 'Authentication canceled.';

  @override
  String get biometricAuthUnavailable =>
      'Device authentication is unavailable on this device.';

  @override
  String get biometricAuthNotEnrolled =>
      'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.';

  @override
  String get biometricAuthLockedOut =>
      'Device authentication is locked. Try again later.';

  @override
  String get biometricAuthInProgress =>
      'Authentication is already in progress.';

  @override
  String get biometricAuthFailedRetry => 'Authentication failed. Please retry.';

  @override
  String get mnemonicUnavailable => 'Mnemonic unavailable.';

  @override
  String get noAssetAvailable => 'No asset available.';

  @override
  String get tabActionUnavailable => 'Tab action is unavailable.';

  @override
  String get loadingAssets => 'Loading assets...';

  @override
  String get selfCustodialWallet => 'Self-Custodial Wallet';

  @override
  String get noHskAssetsYet => 'No HSK assets yet.';

  @override
  String get noSolAssetsYet => 'No SOL assets yet.';

  @override
  String onlySendAssetsOnNetworkToAddress(Object network) {
    return 'Only send assets on $network network to this address.';
  }

  @override
  String get copyAddress => 'Copy Address';

  @override
  String get write12WordsHint =>
      'Write these 12 words down in order and keep them offline.';

  @override
  String get storePhraseWarning =>
      'Store this phrase offline. Anyone with it can control your wallet assets.';

  @override
  String get verifyRecoveryPhrase => 'Verify Recovery Phrase';

  @override
  String verifyEnterWordsAtPositions(Object positions) {
    return 'To continue, enter the words at positions $positions.';
  }

  @override
  String get saving => 'Saving...';

  @override
  String get walletSaveHandlerUnavailable =>
      'Wallet save handler is unavailable. Please retry.';

  @override
  String get deleteWalletFailedRetry =>
      'Failed to delete wallet. Please retry.';

  @override
  String verifyWordMissing(Object index) {
    return 'Please enter word #$index.';
  }

  @override
  String verifyWordIncorrect(Object index) {
    return 'Word #$index is incorrect. Please retry.';
  }

  @override
  String wordLabel(Object index) {
    return 'Word #$index';
  }

  @override
  String wordPlaceholder(Object index) {
    return '$index.';
  }

  @override
  String get importing => 'Importing...';

  @override
  String get pleaseEnterAll12MnemonicWords =>
      'Please enter all 12 mnemonic words.';

  @override
  String get invalidMnemonicFormat =>
      'Invalid mnemonic format. Please check each word.';

  @override
  String get neverShareRecoveryPhrase =>
      'Never share your recovery phrase. Anyone with it can control your wallet assets.';

  @override
  String get reveal => 'Reveal';

  @override
  String get hide => 'Hide';

  @override
  String withdrawHeader(Object assetName) {
    return '$assetName\nTransfer';
  }

  @override
  String clipboardAddressInvalid(Object network) {
    return 'Clipboard address is not a valid $network address.';
  }

  @override
  String get noAssetAvailableForWithdraw => 'No asset available for transfer.';

  @override
  String enterValidRecipientAddress(Object network) {
    return 'Please enter a valid $network recipient address.';
  }

  @override
  String get enterValidAmount => 'Please enter a valid amount.';

  @override
  String get amountExceedsBalance => 'Amount exceeds available balance.';

  @override
  String get withdrawServiceUnavailable => 'Transfer service is unavailable.';

  @override
  String get withdrawRequestSubmitted => 'Transfer request submitted.';

  @override
  String get withdrawFailedRetry => 'Transfer failed. Please retry.';

  @override
  String get kytGuardBlocked =>
      'This address did not pass the security risk check. Transfers are not supported.';

  @override
  String get transferResult => 'Transfer Result';

  @override
  String get withdrawResultPendingTitle => 'Transfer submitted';

  @override
  String get withdrawResultPendingDescription =>
      'Waiting for the network to confirm this transaction.';

  @override
  String get withdrawResultSuccessTitle => 'Transfer completed';

  @override
  String get withdrawResultSuccessDescription =>
      'The transaction has been confirmed on-chain.';

  @override
  String get withdrawResultFailedTitle => 'Transfer failed';

  @override
  String get withdrawResultFailedDescription =>
      'The transaction was submitted but failed on-chain.';

  @override
  String get transactionHash => 'Transaction hash';

  @override
  String get transactionDetails => 'Transaction Details';

  @override
  String get viewOnExplorer => 'View on explorer';

  @override
  String get done => 'Done';

  @override
  String get copied => 'Copied.';

  @override
  String get networkFee => 'Network fee';

  @override
  String get estimating => 'Estimating...';

  @override
  String get amountReceived => 'Amount received';

  @override
  String get withdrawalAmount => 'Transfer amount';

  @override
  String get enterSolanaAddress => 'Enter Solana address';

  @override
  String get enterHashKeyAddress => 'Enter HSK address';

  @override
  String enterChainAddress(Object chain) {
    return 'Enter $chain address (0x...)';
  }

  @override
  String onlyUseNetworkForWithdrawal(Object network) {
    return 'Only use $network network for this transfer.';
  }

  @override
  String get searchDapp => 'Search DApp';

  @override
  String get dappDisclaimer =>
      'The development and maintenance of the following DApp have no relation to HashKey.';

  @override
  String get loadFailedRetry => 'Load failed, please retry';

  @override
  String get noMatchingDapp => 'No matching DApp found';

  @override
  String get dappLinkBlocked => 'This link is blocked.';

  @override
  String get dappLinkVerificationFailed =>
      'This link could not be verified and was blocked.';

  @override
  String get pageLoadFailedRetry =>
      'Page failed to load. Check your network and retry.';

  @override
  String get dapp => 'DApp';

  @override
  String get connectWallet => 'Connect Wallet';

  @override
  String get connectWalletSummary =>
      'This site is requesting access to your wallet.';

  @override
  String get userRejectedRequest => 'User rejected the request.';

  @override
  String get unsupportedWalletMethod => 'Unsupported wallet method.';

  @override
  String get walletRequestFailed => 'Wallet request failed.';

  @override
  String get walletNotTrusted => 'Wallet is not trusted for this DApp.';

  @override
  String get invalidMessagePayload => 'Invalid message payload.';

  @override
  String get invalidTransactionPayload => 'Invalid transaction payload.';

  @override
  String get signMessage => 'Sign Message';

  @override
  String get signTransaction => 'Sign Transaction';

  @override
  String get signTransactions => 'Sign Transactions';

  @override
  String get signAndSend => 'Sign & Send';

  @override
  String get signMessageSummary =>
      'You are about to sign a message for this DApp.';

  @override
  String get signTransactionSummary =>
      'You are about to sign a Solana transaction for this DApp.';

  @override
  String get signTransactionsSummary =>
      'You are about to sign multiple Solana transactions for this DApp.';

  @override
  String get signAndSendSummary =>
      'You are about to sign and send a Solana transaction for this DApp.';

  @override
  String get signAndSendSummaryEvm =>
      'You are about to send an EVM transaction for this DApp.';

  @override
  String approveTokenSpendingTitle(Object token) {
    return 'Approve $token spending';
  }

  @override
  String get approveTokenSpendingTitleUnknown => 'Approve spending';

  @override
  String get confirmSwapTitle => 'Confirm swap';

  @override
  String get contractInteractionSummary =>
      'This transaction will interact with a smart contract.';

  @override
  String get authorizationToken => 'Token';

  @override
  String get authorizationAmount => 'Approval amount';

  @override
  String get authorizedContractAndMethod => 'Authorized contract / method';

  @override
  String get swapContract => 'Swap contract';

  @override
  String get contractAddress => 'Contract address';

  @override
  String get method => 'Method';

  @override
  String get unknownMethod => 'Unknown method';

  @override
  String get unlimitedApproval => 'Unlimited';

  @override
  String unlimitedTokenApproval(Object token) {
    return 'Unlimited $token';
  }

  @override
  String get tokenApprovalWarning =>
      'After approval, this contract can use your token within the approved amount.';

  @override
  String get unlimitedApprovalWarning =>
      'This is an unlimited approval. The contract can continue using this token until you revoke it.';

  @override
  String get swapTransactionWarning =>
      'This is the swap transaction. Review the DApp quote before approving.';

  @override
  String get switchNetwork => 'Switch Network';

  @override
  String get switchNetworkSummary =>
      'This DApp is requesting to switch your EVM network.';

  @override
  String get requestedNetworkNotSupported =>
      'Requested network is not supported.';

  @override
  String get currentWalletNotRequired =>
      'Current wallet is not required by this transaction.';

  @override
  String get invalidSignatureSlot => 'Invalid signature slot in transaction.';

  @override
  String get walletNotConnected => 'Wallet is not connected.';

  @override
  String get localWalletUnavailable => 'Local wallet is unavailable.';

  @override
  String get reject => 'Reject';

  @override
  String get approve => 'Approve';

  @override
  String get messageLabel => 'Message';

  @override
  String get transactionsLabel => 'Transactions';

  @override
  String get recipient => 'Recipient';

  @override
  String get reviewRequestDetails =>
      'Review the details before approving this request.';

  @override
  String get approveTrustedDappWarning =>
      'Only approve requests from DApps you trust.';

  @override
  String messageBytesValue(Object bytes) {
    return '$bytes bytes';
  }

  @override
  String get account => 'Account';

  @override
  String get registerId => 'Register ID';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String walletLabelValue(Object walletId) {
    return 'Wallet: $walletId';
  }

  @override
  String get homeAuthenticatingWallet => 'Authenticating wallet...';

  @override
  String get homeLocalWalletCheckFailed => 'Local wallet check failed';

  @override
  String get homeAuthFailedRetry =>
      'Wallet authentication failed. Please retry.';

  @override
  String get homeNetworkRestrictedSwitchNetworkRetry =>
      'Network access is restricted. Switch network and retry.';
}
