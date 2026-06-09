import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'DApp'**
  String get home;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @contactCustomerService.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactCustomerService;

  /// No description provided for @contactCustomerServiceDescription.
  ///
  /// In en, this message translates to:
  /// **'If you need to report an issue, email us at {email}. To help us investigate, include your wallet address, transaction hash, screenshots, and a brief description. Never share your private key or recovery phrase with anyone.'**
  String contactCustomerServiceDescription(Object email);

  /// No description provided for @copySupportEmail.
  ///
  /// In en, this message translates to:
  /// **'Copy Email'**
  String get copySupportEmail;

  /// No description provided for @supportEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email copied.'**
  String get supportEmailCopied;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @submitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get submitting;

  /// No description provided for @createWallet.
  ///
  /// In en, this message translates to:
  /// **'Create Wallet'**
  String get createWallet;

  /// No description provided for @importWallet.
  ///
  /// In en, this message translates to:
  /// **'Import Wallet'**
  String get importWallet;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get withdraw;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @network.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get network;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'MAX'**
  String get max;

  /// No description provided for @walletSettings.
  ///
  /// In en, this message translates to:
  /// **'Wallet Settings'**
  String get walletSettings;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @exportRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Export Recovery Phrase'**
  String get exportRecoveryPhrase;

  /// No description provided for @deleteWallet.
  ///
  /// In en, this message translates to:
  /// **'Delete Wallet'**
  String get deleteWallet;

  /// No description provided for @deleteWalletConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this wallet?'**
  String get deleteWalletConfirmTitle;

  /// No description provided for @deleteWalletConfirmDescription.
  ///
  /// In en, this message translates to:
  /// **'This removes the local wallet account and login session from this device. Make sure you have backed up your recovery phrase before continuing.'**
  String get deleteWalletConfirmDescription;

  /// No description provided for @confirmDeleteWallet.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDeleteWallet;

  /// No description provided for @recoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Recovery Phrase'**
  String get recoveryPhrase;

  /// No description provided for @mnemonic12Words.
  ///
  /// In en, this message translates to:
  /// **'Mnemonic (12 words)'**
  String get mnemonic12Words;

  /// No description provided for @walletAddressUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Wallet address unavailable'**
  String get walletAddressUnavailable;

  /// No description provided for @addressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied.'**
  String get addressCopied;

  /// No description provided for @recoveryPhraseCopied.
  ///
  /// In en, this message translates to:
  /// **'Recovery phrase copied.'**
  String get recoveryPhraseCopied;

  /// No description provided for @mnemonicCopied.
  ///
  /// In en, this message translates to:
  /// **'Mnemonic copied.'**
  String get mnemonicCopied;

  /// No description provided for @walletImported.
  ///
  /// In en, this message translates to:
  /// **'Wallet imported.'**
  String get walletImported;

  /// No description provided for @walletOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'One wallet for Web3'**
  String get walletOnboardingTitle;

  /// No description provided for @walletOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet · Trading · NFT · Earn · DApp'**
  String get walletOnboardingSubtitle;

  /// No description provided for @walletAgreementPrefix.
  ///
  /// In en, this message translates to:
  /// **'Agree to '**
  String get walletAgreementPrefix;

  /// No description provided for @walletAgreementUserAgreement.
  ///
  /// In en, this message translates to:
  /// **'User Agreement'**
  String get walletAgreementUserAgreement;

  /// No description provided for @walletAgreementAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get walletAgreementAnd;

  /// No description provided for @walletAgreementPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get walletAgreementPrivacyPolicy;

  /// No description provided for @walletAgreementSuffix.
  ///
  /// In en, this message translates to:
  /// **''**
  String get walletAgreementSuffix;

  /// No description provided for @walletAgreementRequired.
  ///
  /// In en, this message translates to:
  /// **'Please read and agree to the User Agreement and Privacy Policy first.'**
  String get walletAgreementRequired;

  /// No description provided for @saveFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Save failed. Please retry.'**
  String get saveFailedRetry;

  /// No description provided for @importFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Please retry.'**
  String get importFailedRetry;

  /// No description provided for @failedLoadAssets.
  ///
  /// In en, this message translates to:
  /// **'Failed to load assets.'**
  String get failedLoadAssets;

  /// No description provided for @failedLoadMnemonicRetry.
  ///
  /// In en, this message translates to:
  /// **'Failed to load mnemonic. Please retry.'**
  String get failedLoadMnemonicRetry;

  /// No description provided for @authenticateToRevealMnemonic.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to reveal your recovery phrase.'**
  String get authenticateToRevealMnemonic;

  /// No description provided for @verifyToCreateWallet.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to create this wallet.'**
  String get verifyToCreateWallet;

  /// No description provided for @verifyToImportWallet.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to import this wallet.'**
  String get verifyToImportWallet;

  /// No description provided for @verifyToDeleteWallet.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to delete this wallet.'**
  String get verifyToDeleteWallet;

  /// No description provided for @verifyToTransfer.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to authorize this transfer.'**
  String get verifyToTransfer;

  /// No description provided for @verifyToSignDappMessage.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to sign this DApp message.'**
  String get verifyToSignDappMessage;

  /// No description provided for @verifyToSendDappTransaction.
  ///
  /// In en, this message translates to:
  /// **'Verify with your device lock to send this DApp transaction.'**
  String get verifyToSendDappTransaction;

  /// No description provided for @biometricAuthCanceled.
  ///
  /// In en, this message translates to:
  /// **'Authentication canceled.'**
  String get biometricAuthCanceled;

  /// No description provided for @biometricAuthUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Device authentication is unavailable on this device.'**
  String get biometricAuthUnavailable;

  /// No description provided for @biometricAuthNotEnrolled.
  ///
  /// In en, this message translates to:
  /// **'Set up a device lock, Face ID, Touch ID, or fingerprint authentication first.'**
  String get biometricAuthNotEnrolled;

  /// No description provided for @biometricAuthLockedOut.
  ///
  /// In en, this message translates to:
  /// **'Device authentication is locked. Try again later.'**
  String get biometricAuthLockedOut;

  /// No description provided for @biometricAuthInProgress.
  ///
  /// In en, this message translates to:
  /// **'Authentication is already in progress.'**
  String get biometricAuthInProgress;

  /// No description provided for @biometricAuthFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Please retry.'**
  String get biometricAuthFailedRetry;

  /// No description provided for @mnemonicUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Mnemonic unavailable.'**
  String get mnemonicUnavailable;

  /// No description provided for @noAssetAvailable.
  ///
  /// In en, this message translates to:
  /// **'No asset available.'**
  String get noAssetAvailable;

  /// No description provided for @tabActionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Tab action is unavailable.'**
  String get tabActionUnavailable;

  /// No description provided for @loadingAssets.
  ///
  /// In en, this message translates to:
  /// **'Loading assets...'**
  String get loadingAssets;

  /// No description provided for @selfCustodialWallet.
  ///
  /// In en, this message translates to:
  /// **'Self-Custodial Wallet'**
  String get selfCustodialWallet;

  /// No description provided for @noHskAssetsYet.
  ///
  /// In en, this message translates to:
  /// **'No HSK assets yet.'**
  String get noHskAssetsYet;

  /// No description provided for @noSolAssetsYet.
  ///
  /// In en, this message translates to:
  /// **'No SOL assets yet.'**
  String get noSolAssetsYet;

  /// No description provided for @onlySendAssetsOnNetworkToAddress.
  ///
  /// In en, this message translates to:
  /// **'Only send assets on {network} network to this address.'**
  String onlySendAssetsOnNetworkToAddress(Object network);

  /// No description provided for @copyAddress.
  ///
  /// In en, this message translates to:
  /// **'Copy Address'**
  String get copyAddress;

  /// No description provided for @write12WordsHint.
  ///
  /// In en, this message translates to:
  /// **'Write these 12 words down in order and keep them offline.'**
  String get write12WordsHint;

  /// No description provided for @storePhraseWarning.
  ///
  /// In en, this message translates to:
  /// **'Store this phrase offline. Anyone with it can control your wallet assets.'**
  String get storePhraseWarning;

  /// No description provided for @verifyRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Verify Recovery Phrase'**
  String get verifyRecoveryPhrase;

  /// No description provided for @verifyEnterWordsAtPositions.
  ///
  /// In en, this message translates to:
  /// **'To continue, enter the words at positions {positions}.'**
  String verifyEnterWordsAtPositions(Object positions);

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @walletSaveHandlerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Wallet save handler is unavailable. Please retry.'**
  String get walletSaveHandlerUnavailable;

  /// No description provided for @deleteWalletFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete wallet. Please retry.'**
  String get deleteWalletFailedRetry;

  /// No description provided for @verifyWordMissing.
  ///
  /// In en, this message translates to:
  /// **'Please enter word #{index}.'**
  String verifyWordMissing(Object index);

  /// No description provided for @verifyWordIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Word #{index} is incorrect. Please retry.'**
  String verifyWordIncorrect(Object index);

  /// No description provided for @wordLabel.
  ///
  /// In en, this message translates to:
  /// **'Word #{index}'**
  String wordLabel(Object index);

  /// No description provided for @wordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'{index}.'**
  String wordPlaceholder(Object index);

  /// No description provided for @importing.
  ///
  /// In en, this message translates to:
  /// **'Importing...'**
  String get importing;

  /// No description provided for @pleaseEnterAll12MnemonicWords.
  ///
  /// In en, this message translates to:
  /// **'Please enter all 12 mnemonic words.'**
  String get pleaseEnterAll12MnemonicWords;

  /// No description provided for @invalidMnemonicFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid mnemonic format. Please check each word.'**
  String get invalidMnemonicFormat;

  /// No description provided for @neverShareRecoveryPhrase.
  ///
  /// In en, this message translates to:
  /// **'Never share your recovery phrase. Anyone with it can control your wallet assets.'**
  String get neverShareRecoveryPhrase;

  /// No description provided for @reveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get reveal;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @withdrawHeader.
  ///
  /// In en, this message translates to:
  /// **'{assetName}\nTransfer'**
  String withdrawHeader(Object assetName);

  /// No description provided for @clipboardAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Clipboard address is not a valid {network} address.'**
  String clipboardAddressInvalid(Object network);

  /// No description provided for @noAssetAvailableForWithdraw.
  ///
  /// In en, this message translates to:
  /// **'No asset available for transfer.'**
  String get noAssetAvailableForWithdraw;

  /// No description provided for @enterValidRecipientAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid {network} recipient address.'**
  String enterValidRecipientAddress(Object network);

  /// No description provided for @enterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount.'**
  String get enterValidAmount;

  /// No description provided for @amountExceedsBalance.
  ///
  /// In en, this message translates to:
  /// **'Amount exceeds available balance.'**
  String get amountExceedsBalance;

  /// No description provided for @withdrawServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Transfer service is unavailable.'**
  String get withdrawServiceUnavailable;

  /// No description provided for @withdrawRequestSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Transfer request submitted.'**
  String get withdrawRequestSubmitted;

  /// No description provided for @withdrawFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Transfer failed. Please retry.'**
  String get withdrawFailedRetry;

  /// No description provided for @kytGuardBlocked.
  ///
  /// In en, this message translates to:
  /// **'This address did not pass the security risk check. Transfers are not supported.'**
  String get kytGuardBlocked;

  /// No description provided for @transferResult.
  ///
  /// In en, this message translates to:
  /// **'Transfer Result'**
  String get transferResult;

  /// No description provided for @withdrawResultPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer submitted'**
  String get withdrawResultPendingTitle;

  /// No description provided for @withdrawResultPendingDescription.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the network to confirm this transaction.'**
  String get withdrawResultPendingDescription;

  /// No description provided for @withdrawResultSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer completed'**
  String get withdrawResultSuccessTitle;

  /// No description provided for @withdrawResultSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'The transaction has been confirmed on-chain.'**
  String get withdrawResultSuccessDescription;

  /// No description provided for @withdrawResultFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer failed'**
  String get withdrawResultFailedTitle;

  /// No description provided for @withdrawResultFailedDescription.
  ///
  /// In en, this message translates to:
  /// **'The transaction was submitted but failed on-chain.'**
  String get withdrawResultFailedDescription;

  /// No description provided for @transactionHash.
  ///
  /// In en, this message translates to:
  /// **'Transaction hash'**
  String get transactionHash;

  /// No description provided for @transactionDetails.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get transactionDetails;

  /// No description provided for @viewOnExplorer.
  ///
  /// In en, this message translates to:
  /// **'View on explorer'**
  String get viewOnExplorer;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get copied;

  /// No description provided for @networkFee.
  ///
  /// In en, this message translates to:
  /// **'Network fee'**
  String get networkFee;

  /// No description provided for @estimating.
  ///
  /// In en, this message translates to:
  /// **'Estimating...'**
  String get estimating;

  /// No description provided for @amountReceived.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get amountReceived;

  /// No description provided for @withdrawalAmount.
  ///
  /// In en, this message translates to:
  /// **'Transfer amount'**
  String get withdrawalAmount;

  /// No description provided for @enterSolanaAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter Solana address'**
  String get enterSolanaAddress;

  /// No description provided for @enterHashKeyAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter HSK address'**
  String get enterHashKeyAddress;

  /// No description provided for @enterChainAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter {chain} address (0x...)'**
  String enterChainAddress(Object chain);

  /// No description provided for @onlyUseNetworkForWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Only use {network} network for this transfer.'**
  String onlyUseNetworkForWithdrawal(Object network);

  /// No description provided for @searchDapp.
  ///
  /// In en, this message translates to:
  /// **'Search DApp'**
  String get searchDapp;

  /// No description provided for @dappDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The development and maintenance of the following DApp have no relation to HashKey.'**
  String get dappDisclaimer;

  /// No description provided for @loadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Load failed, please retry'**
  String get loadFailedRetry;

  /// No description provided for @noMatchingDapp.
  ///
  /// In en, this message translates to:
  /// **'No matching DApp found'**
  String get noMatchingDapp;

  /// No description provided for @dappLinkBlocked.
  ///
  /// In en, this message translates to:
  /// **'This link is blocked.'**
  String get dappLinkBlocked;

  /// No description provided for @dappLinkVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'This link could not be verified and was blocked.'**
  String get dappLinkVerificationFailed;

  /// No description provided for @pageLoadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Page failed to load. Check your network and retry.'**
  String get pageLoadFailedRetry;

  /// No description provided for @dapp.
  ///
  /// In en, this message translates to:
  /// **'DApp'**
  String get dapp;

  /// No description provided for @connectWallet.
  ///
  /// In en, this message translates to:
  /// **'Connect Wallet'**
  String get connectWallet;

  /// No description provided for @connectWalletSummary.
  ///
  /// In en, this message translates to:
  /// **'This site is requesting access to your wallet.'**
  String get connectWalletSummary;

  /// No description provided for @userRejectedRequest.
  ///
  /// In en, this message translates to:
  /// **'User rejected the request.'**
  String get userRejectedRequest;

  /// No description provided for @unsupportedWalletMethod.
  ///
  /// In en, this message translates to:
  /// **'Unsupported wallet method.'**
  String get unsupportedWalletMethod;

  /// No description provided for @walletRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Wallet request failed.'**
  String get walletRequestFailed;

  /// No description provided for @walletNotTrusted.
  ///
  /// In en, this message translates to:
  /// **'Wallet is not trusted for this DApp.'**
  String get walletNotTrusted;

  /// No description provided for @invalidMessagePayload.
  ///
  /// In en, this message translates to:
  /// **'Invalid message payload.'**
  String get invalidMessagePayload;

  /// No description provided for @invalidTransactionPayload.
  ///
  /// In en, this message translates to:
  /// **'Invalid transaction payload.'**
  String get invalidTransactionPayload;

  /// No description provided for @signMessage.
  ///
  /// In en, this message translates to:
  /// **'Sign Message'**
  String get signMessage;

  /// No description provided for @signTransaction.
  ///
  /// In en, this message translates to:
  /// **'Sign Transaction'**
  String get signTransaction;

  /// No description provided for @signTransactions.
  ///
  /// In en, this message translates to:
  /// **'Sign Transactions'**
  String get signTransactions;

  /// No description provided for @signAndSend.
  ///
  /// In en, this message translates to:
  /// **'Sign & Send'**
  String get signAndSend;

  /// No description provided for @signMessageSummary.
  ///
  /// In en, this message translates to:
  /// **'You are about to sign a message for this DApp.'**
  String get signMessageSummary;

  /// No description provided for @signTransactionSummary.
  ///
  /// In en, this message translates to:
  /// **'You are about to sign a Solana transaction for this DApp.'**
  String get signTransactionSummary;

  /// No description provided for @signTransactionsSummary.
  ///
  /// In en, this message translates to:
  /// **'You are about to sign multiple Solana transactions for this DApp.'**
  String get signTransactionsSummary;

  /// No description provided for @signAndSendSummary.
  ///
  /// In en, this message translates to:
  /// **'You are about to sign and send a Solana transaction for this DApp.'**
  String get signAndSendSummary;

  /// No description provided for @signAndSendSummaryEvm.
  ///
  /// In en, this message translates to:
  /// **'You are about to send an EVM transaction for this DApp.'**
  String get signAndSendSummaryEvm;

  /// No description provided for @approveTokenSpendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve {token} spending'**
  String approveTokenSpendingTitle(Object token);

  /// No description provided for @approveTokenSpendingTitleUnknown.
  ///
  /// In en, this message translates to:
  /// **'Approve spending'**
  String get approveTokenSpendingTitleUnknown;

  /// No description provided for @confirmSwapTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm swap'**
  String get confirmSwapTitle;

  /// No description provided for @contractInteractionSummary.
  ///
  /// In en, this message translates to:
  /// **'This transaction will interact with a smart contract.'**
  String get contractInteractionSummary;

  /// No description provided for @authorizationToken.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get authorizationToken;

  /// No description provided for @authorizationAmount.
  ///
  /// In en, this message translates to:
  /// **'Approval amount'**
  String get authorizationAmount;

  /// No description provided for @authorizedContractAndMethod.
  ///
  /// In en, this message translates to:
  /// **'Authorized contract / method'**
  String get authorizedContractAndMethod;

  /// No description provided for @swapContract.
  ///
  /// In en, this message translates to:
  /// **'Swap contract'**
  String get swapContract;

  /// No description provided for @contractAddress.
  ///
  /// In en, this message translates to:
  /// **'Contract address'**
  String get contractAddress;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @unknownMethod.
  ///
  /// In en, this message translates to:
  /// **'Unknown method'**
  String get unknownMethod;

  /// No description provided for @unlimitedApproval.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimitedApproval;

  /// No description provided for @unlimitedTokenApproval.
  ///
  /// In en, this message translates to:
  /// **'Unlimited {token}'**
  String unlimitedTokenApproval(Object token);

  /// No description provided for @tokenApprovalWarning.
  ///
  /// In en, this message translates to:
  /// **'After approval, this contract can use your token within the approved amount.'**
  String get tokenApprovalWarning;

  /// No description provided for @unlimitedApprovalWarning.
  ///
  /// In en, this message translates to:
  /// **'This is an unlimited approval. The contract can continue using this token until you revoke it.'**
  String get unlimitedApprovalWarning;

  /// No description provided for @swapTransactionWarning.
  ///
  /// In en, this message translates to:
  /// **'This is the swap transaction. Review the DApp quote before approving.'**
  String get swapTransactionWarning;

  /// No description provided for @switchNetwork.
  ///
  /// In en, this message translates to:
  /// **'Switch Network'**
  String get switchNetwork;

  /// No description provided for @switchNetworkSummary.
  ///
  /// In en, this message translates to:
  /// **'This DApp is requesting to switch your EVM network.'**
  String get switchNetworkSummary;

  /// No description provided for @requestedNetworkNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Requested network is not supported.'**
  String get requestedNetworkNotSupported;

  /// No description provided for @currentWalletNotRequired.
  ///
  /// In en, this message translates to:
  /// **'Current wallet is not required by this transaction.'**
  String get currentWalletNotRequired;

  /// No description provided for @invalidSignatureSlot.
  ///
  /// In en, this message translates to:
  /// **'Invalid signature slot in transaction.'**
  String get invalidSignatureSlot;

  /// No description provided for @walletNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Wallet is not connected.'**
  String get walletNotConnected;

  /// No description provided for @localWalletUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Local wallet is unavailable.'**
  String get localWalletUnavailable;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @messageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageLabel;

  /// No description provided for @transactionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactionsLabel;

  /// No description provided for @recipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get recipient;

  /// No description provided for @reviewRequestDetails.
  ///
  /// In en, this message translates to:
  /// **'Review the details before approving this request.'**
  String get reviewRequestDetails;

  /// No description provided for @approveTrustedDappWarning.
  ///
  /// In en, this message translates to:
  /// **'Only approve requests from DApps you trust.'**
  String get approveTrustedDappWarning;

  /// No description provided for @messageBytesValue.
  ///
  /// In en, this message translates to:
  /// **'{bytes} bytes'**
  String messageBytesValue(Object bytes);

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @registerId.
  ///
  /// In en, this message translates to:
  /// **'Register ID'**
  String get registerId;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @walletLabelValue.
  ///
  /// In en, this message translates to:
  /// **'Wallet: {walletId}'**
  String walletLabelValue(Object walletId);

  /// No description provided for @homeAuthenticatingWallet.
  ///
  /// In en, this message translates to:
  /// **'Authenticating wallet...'**
  String get homeAuthenticatingWallet;

  /// No description provided for @homeLocalWalletCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Local wallet check failed'**
  String get homeLocalWalletCheckFailed;

  /// No description provided for @homeAuthFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Wallet authentication failed. Please retry.'**
  String get homeAuthFailedRetry;

  /// No description provided for @homeNetworkRestrictedSwitchNetworkRetry.
  ///
  /// In en, this message translates to:
  /// **'Network access is restricted. Switch network and retry.'**
  String get homeNetworkRestrictedSwitchNetworkRetry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
