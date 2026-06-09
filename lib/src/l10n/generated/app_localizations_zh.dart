// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get loading => '加载中...';

  @override
  String get retry => '重试';

  @override
  String get refresh => '刷新';

  @override
  String get home => 'DApp';

  @override
  String get wallet => '钱包';

  @override
  String get copy => '复制';

  @override
  String get contactCustomerService => '联系客服';

  @override
  String contactCustomerServiceDescription(Object email) {
    return '如需反馈使用问题，请发送邮件至 $email。为了帮助我们定位问题，建议您在邮件中附上钱包地址、交易哈希、问题截图和简要描述。请勿向任何人提供私钥或助记词。';
  }

  @override
  String get copySupportEmail => '复制邮箱';

  @override
  String get supportEmailCopied => '邮箱已复制。';

  @override
  String get continueAction => '继续';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get submit => '提交';

  @override
  String get submitting => '提交中...';

  @override
  String get createWallet => '创建钱包';

  @override
  String get importWallet => '导入钱包';

  @override
  String get deposit => '充值';

  @override
  String get withdraw => '转账';

  @override
  String get name => '名称';

  @override
  String get amount => '数量';

  @override
  String get network => '网络';

  @override
  String get address => '地址';

  @override
  String get balance => '余额';

  @override
  String get max => '全部';

  @override
  String get walletSettings => '钱包设置';

  @override
  String get security => '安全';

  @override
  String get exportRecoveryPhrase => '导出助记词';

  @override
  String get deleteWallet => '删除钱包';

  @override
  String get deleteWalletConfirmTitle => '删除这个钱包？';

  @override
  String get deleteWalletConfirmDescription =>
      '这会从当前设备移除本地钱包账户和登录状态。继续前请确认你已备份助记词。';

  @override
  String get confirmDeleteWallet => '确认删除';

  @override
  String get recoveryPhrase => '助记词';

  @override
  String get mnemonic12Words => '助记词（12 个单词）';

  @override
  String get walletAddressUnavailable => '钱包地址不可用';

  @override
  String get addressCopied => '地址已复制。';

  @override
  String get recoveryPhraseCopied => '助记词已复制。';

  @override
  String get mnemonicCopied => '助记词已复制。';

  @override
  String get walletImported => '钱包已导入。';

  @override
  String get walletOnboardingTitle => 'Web3 入口，一个就够';

  @override
  String get walletOnboardingSubtitle => '钱包 · 交易 · NFT · 赚币 · DApp';

  @override
  String get walletAgreementPrefix => '同意《';

  @override
  String get walletAgreementUserAgreement => '用户协议';

  @override
  String get walletAgreementAnd => '》与《';

  @override
  String get walletAgreementPrivacyPolicy => '隐私政策';

  @override
  String get walletAgreementSuffix => '》';

  @override
  String get walletAgreementRequired => '请先阅读并同意《用户协议》和《隐私政策》。';

  @override
  String get saveFailedRetry => '保存失败，请重试。';

  @override
  String get importFailedRetry => '导入失败，请重试。';

  @override
  String get failedLoadAssets => '资产加载失败。';

  @override
  String get failedLoadMnemonicRetry => '助记词加载失败，请重试。';

  @override
  String get authenticateToRevealMnemonic => '请通过设备锁验证以显示助记词。';

  @override
  String get verifyToCreateWallet => '请通过设备锁验证以创建钱包。';

  @override
  String get verifyToImportWallet => '请通过设备锁验证以导入钱包。';

  @override
  String get verifyToDeleteWallet => '请通过设备锁验证以删除钱包。';

  @override
  String get verifyToTransfer => '请通过设备锁验证以授权本次转账。';

  @override
  String get verifyToSignDappMessage => '请通过设备锁验证以签署本次 DApp 消息。';

  @override
  String get verifyToSendDappTransaction => '请通过设备锁验证以发送本次 DApp 交易。';

  @override
  String get biometricAuthCanceled => '认证已取消。';

  @override
  String get biometricAuthUnavailable => '当前设备不支持设备验证。';

  @override
  String get biometricAuthNotEnrolled => '请先设置设备锁、Face ID、Touch ID 或指纹认证。';

  @override
  String get biometricAuthLockedOut => '设备验证已锁定，请稍后重试。';

  @override
  String get biometricAuthInProgress => '认证正在进行中。';

  @override
  String get biometricAuthFailedRetry => '认证失败，请重试。';

  @override
  String get mnemonicUnavailable => '助记词不可用。';

  @override
  String get noAssetAvailable => '暂无可用资产。';

  @override
  String get tabActionUnavailable => '标签操作不可用。';

  @override
  String get loadingAssets => '资产加载中...';

  @override
  String get selfCustodialWallet => '自托管钱包';

  @override
  String get noHskAssetsYet => '暂无 HSK 资产。';

  @override
  String get noSolAssetsYet => '暂无 SOL 资产。';

  @override
  String onlySendAssetsOnNetworkToAddress(Object network) {
    return '请仅向该地址转入 $network 网络资产。';
  }

  @override
  String get copyAddress => '复制地址';

  @override
  String get write12WordsHint => '请按顺序抄写这 12 个单词并离线保存。';

  @override
  String get storePhraseWarning => '请离线保管助记词，任何拿到助记词的人都可控制你的钱包资产。';

  @override
  String get verifyRecoveryPhrase => '校验助记词';

  @override
  String verifyEnterWordsAtPositions(Object positions) {
    return '继续前，请填写第 $positions 个单词。';
  }

  @override
  String get saving => '保存中...';

  @override
  String get walletSaveHandlerUnavailable => '钱包保存处理器不可用，请重试。';

  @override
  String get deleteWalletFailedRetry => '删除钱包失败，请重试。';

  @override
  String verifyWordMissing(Object index) {
    return '请输入第 $index 个单词。';
  }

  @override
  String verifyWordIncorrect(Object index) {
    return '第 $index 个单词不正确，请重试。';
  }

  @override
  String wordLabel(Object index) {
    return '第 $index 个单词';
  }

  @override
  String wordPlaceholder(Object index) {
    return '$index.';
  }

  @override
  String get importing => '导入中...';

  @override
  String get pleaseEnterAll12MnemonicWords => '请输入全部 12 个助记词。';

  @override
  String get invalidMnemonicFormat => '助记词格式无效，请检查每个单词。';

  @override
  String get neverShareRecoveryPhrase => '切勿分享助记词，任何持有者都可以控制你的钱包资产。';

  @override
  String get reveal => '显示';

  @override
  String get hide => '隐藏';

  @override
  String withdrawHeader(Object assetName) {
    return '$assetName\n转账';
  }

  @override
  String clipboardAddressInvalid(Object network) {
    return '剪贴板地址不是有效的 $network 地址。';
  }

  @override
  String get noAssetAvailableForWithdraw => '暂无可转账资产。';

  @override
  String enterValidRecipientAddress(Object network) {
    return '请输入有效的 $network 收款地址。';
  }

  @override
  String get enterValidAmount => '请输入有效金额。';

  @override
  String get amountExceedsBalance => '金额超过可用余额。';

  @override
  String get withdrawServiceUnavailable => '转账服务不可用。';

  @override
  String get withdrawRequestSubmitted => '转账请求已提交。';

  @override
  String get withdrawFailedRetry => '转账失败，请重试。';

  @override
  String get kytGuardBlocked => '该地址未通过安全风控校验，暂不支持转账。';

  @override
  String get transferResult => '转账结果';

  @override
  String get withdrawResultPendingTitle => '转账已提交';

  @override
  String get withdrawResultPendingDescription => '正在等待网络确认这笔交易。';

  @override
  String get withdrawResultSuccessTitle => '转账完成';

  @override
  String get withdrawResultSuccessDescription => '交易已在链上确认。';

  @override
  String get withdrawResultFailedTitle => '转账失败';

  @override
  String get withdrawResultFailedDescription => '交易已提交，但链上执行失败。';

  @override
  String get transactionHash => '交易哈希';

  @override
  String get transactionDetails => '交易详情';

  @override
  String get viewOnExplorer => '在浏览器中查看';

  @override
  String get done => '完成';

  @override
  String get copied => '已复制。';

  @override
  String get networkFee => '网络费';

  @override
  String get estimating => '估算中...';

  @override
  String get amountReceived => '到账数量';

  @override
  String get withdrawalAmount => '转账数量';

  @override
  String get enterSolanaAddress => '请输入 Solana 地址';

  @override
  String get enterHashKeyAddress => '请输入 HSK 地址';

  @override
  String enterChainAddress(Object chain) {
    return '请输入 $chain 地址（0x...）';
  }

  @override
  String onlyUseNetworkForWithdrawal(Object network) {
    return '该转账仅支持 $network 网络。';
  }

  @override
  String get searchDapp => '搜索 DApp';

  @override
  String get dappDisclaimer => '以下 DApp 的开发与维护与 HashKey 无关。';

  @override
  String get loadFailedRetry => '加载失败，请重试';

  @override
  String get noMatchingDapp => '未找到匹配的 DApp';

  @override
  String get dappLinkBlocked => '该链接已被拦截。';

  @override
  String get dappLinkVerificationFailed => '该链接无法完成安全校验，已被拦截。';

  @override
  String get pageLoadFailedRetry => '页面加载失败，请检查网络后重试。';

  @override
  String get dapp => 'DApp';

  @override
  String get connectWallet => '连接钱包';

  @override
  String get connectWalletSummary => '该站点正在请求访问你的钱包。';

  @override
  String get userRejectedRequest => '用户已拒绝请求。';

  @override
  String get unsupportedWalletMethod => '不支持的钱包方法。';

  @override
  String get walletRequestFailed => '钱包请求失败。';

  @override
  String get walletNotTrusted => '该 DApp 尚未被信任。';

  @override
  String get invalidMessagePayload => '消息参数无效。';

  @override
  String get invalidTransactionPayload => '交易参数无效。';

  @override
  String get signMessage => '签名消息';

  @override
  String get signTransaction => '签名交易';

  @override
  String get signTransactions => '批量签名';

  @override
  String get signAndSend => '签名并发送';

  @override
  String get signMessageSummary => '你将为该 DApp 签名一条消息。';

  @override
  String get signTransactionSummary => '你将为该 DApp 签名一笔 Solana 交易。';

  @override
  String get signTransactionsSummary => '你将为该 DApp 批量签名多笔 Solana 交易。';

  @override
  String get signAndSendSummary => '你将为该 DApp 签名并发送一笔 Solana 交易。';

  @override
  String get signAndSendSummaryEvm => '你将为该 DApp 发送一笔 EVM 交易。';

  @override
  String approveTokenSpendingTitle(Object token) {
    return '授权 $token';
  }

  @override
  String get approveTokenSpendingTitleUnknown => '授权';

  @override
  String get confirmSwapTitle => '确认兑换';

  @override
  String get contractInteractionSummary => '该交易将与智能合约交互。';

  @override
  String get authorizationToken => '授权代币';

  @override
  String get authorizationAmount => '授权数量';

  @override
  String get authorizedContractAndMethod => '授权合约 / 方法';

  @override
  String get swapContract => '兑换合约';

  @override
  String get contractAddress => '合约地址';

  @override
  String get method => '方法';

  @override
  String get unknownMethod => '未知方法';

  @override
  String get unlimitedApproval => '无限授权';

  @override
  String unlimitedTokenApproval(Object token) {
    return '无限 $token';
  }

  @override
  String get tokenApprovalWarning => '授权后，该合约可在授权额度内使用你的代币。';

  @override
  String get unlimitedApprovalWarning => '这是无限授权。该合约可持续使用该代币，直到你撤销授权。';

  @override
  String get swapTransactionWarning => '这是兑换交易，请在同意前确认 DApp 报价。';

  @override
  String get switchNetwork => '切换网络';

  @override
  String get switchNetworkSummary => '该 DApp 正在请求切换你的 EVM 网络。';

  @override
  String get requestedNetworkNotSupported => '请求的网络暂不支持。';

  @override
  String get currentWalletNotRequired => '当前钱包不是该交易所需签名账户。';

  @override
  String get invalidSignatureSlot => '交易签名槽位无效。';

  @override
  String get walletNotConnected => '钱包尚未连接。';

  @override
  String get localWalletUnavailable => '本地钱包不可用。';

  @override
  String get reject => '拒绝';

  @override
  String get approve => '同意';

  @override
  String get messageLabel => '消息';

  @override
  String get transactionsLabel => '交易数';

  @override
  String get recipient => '收款地址';

  @override
  String get reviewRequestDetails => '请在同意前确认以下请求详情。';

  @override
  String get approveTrustedDappWarning => '仅同意你信任的 DApp 请求。';

  @override
  String messageBytesValue(Object bytes) {
    return '$bytes 字节';
  }

  @override
  String get account => '账户';

  @override
  String get registerId => '注册 ID';

  @override
  String get login => '登录';

  @override
  String get register => '注册';

  @override
  String walletLabelValue(Object walletId) {
    return '钱包：$walletId';
  }

  @override
  String get homeAuthenticatingWallet => '正在验证钱包身份...';

  @override
  String get homeLocalWalletCheckFailed => '本地钱包检查失败';

  @override
  String get homeAuthFailedRetry => '钱包鉴权失败，请稍后重试';

  @override
  String get homeNetworkRestrictedSwitchNetworkRetry => '网络访问受限，请切换网络后重试';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get loading => '載入中...';

  @override
  String get retry => '重試';

  @override
  String get refresh => '刷新';

  @override
  String get home => 'DApp';

  @override
  String get wallet => '錢包';

  @override
  String get copy => '複製';

  @override
  String get contactCustomerService => '聯絡客服';

  @override
  String contactCustomerServiceDescription(Object email) {
    return '如需回報使用問題，請傳送電子郵件至 $email。為了協助我們定位問題，建議你在郵件中附上錢包地址、交易哈希、問題截圖和簡要描述。請勿向任何人提供私鑰或助記詞。';
  }

  @override
  String get copySupportEmail => '複製電郵';

  @override
  String get supportEmailCopied => '電郵已複製。';

  @override
  String get continueAction => '繼續';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確認';

  @override
  String get submit => '提交';

  @override
  String get submitting => '提交中...';

  @override
  String get createWallet => '建立錢包';

  @override
  String get importWallet => '匯入錢包';

  @override
  String get deposit => '充值';

  @override
  String get withdraw => '轉賬';

  @override
  String get name => '名稱';

  @override
  String get amount => '數量';

  @override
  String get network => '網絡';

  @override
  String get address => '地址';

  @override
  String get balance => '餘額';

  @override
  String get max => '全部';

  @override
  String get walletSettings => '錢包設定';

  @override
  String get security => '安全';

  @override
  String get exportRecoveryPhrase => '匯出助記詞';

  @override
  String get deleteWallet => '刪除錢包';

  @override
  String get deleteWalletConfirmTitle => '刪除此錢包？';

  @override
  String get deleteWalletConfirmDescription =>
      '這會從目前裝置移除本地錢包賬戶和登入狀態。繼續前請確認你已備份助記詞。';

  @override
  String get confirmDeleteWallet => '確認刪除';

  @override
  String get recoveryPhrase => '助記詞';

  @override
  String get mnemonic12Words => '助記詞（12 個單詞）';

  @override
  String get walletAddressUnavailable => '錢包地址不可用';

  @override
  String get addressCopied => '地址已複製。';

  @override
  String get recoveryPhraseCopied => '助記詞已複製。';

  @override
  String get mnemonicCopied => '助記詞已複製。';

  @override
  String get walletImported => '錢包已匯入。';

  @override
  String get walletOnboardingTitle => 'Web3 入口，一個就夠';

  @override
  String get walletOnboardingSubtitle => '錢包 · 交易 · NFT · 賺幣 · DApp';

  @override
  String get walletAgreementPrefix => '同意《';

  @override
  String get walletAgreementUserAgreement => '用戶協議';

  @override
  String get walletAgreementAnd => '》與《';

  @override
  String get walletAgreementPrivacyPolicy => '私隱政策';

  @override
  String get walletAgreementSuffix => '》';

  @override
  String get walletAgreementRequired => '請先閱讀並同意《用戶協議》和《私隱政策》。';

  @override
  String get saveFailedRetry => '儲存失敗，請重試。';

  @override
  String get importFailedRetry => '匯入失敗，請重試。';

  @override
  String get failedLoadAssets => '資產載入失敗。';

  @override
  String get failedLoadMnemonicRetry => '助記詞載入失敗，請重試。';

  @override
  String get authenticateToRevealMnemonic => '請透過裝置鎖驗證以顯示助記詞。';

  @override
  String get verifyToCreateWallet => '請透過裝置鎖驗證以建立錢包。';

  @override
  String get verifyToImportWallet => '請透過裝置鎖驗證以匯入錢包。';

  @override
  String get verifyToDeleteWallet => '請透過裝置鎖驗證以刪除錢包。';

  @override
  String get verifyToTransfer => '請透過裝置鎖驗證以授權本次轉賬。';

  @override
  String get verifyToSignDappMessage => '請透過裝置鎖驗證以簽署本次 DApp 消息。';

  @override
  String get verifyToSendDappTransaction => '請透過裝置鎖驗證以發送本次 DApp 交易。';

  @override
  String get biometricAuthCanceled => '驗證已取消。';

  @override
  String get biometricAuthUnavailable => '目前裝置不支援裝置驗證。';

  @override
  String get biometricAuthNotEnrolled => '請先設定裝置鎖、Face ID、Touch ID 或指紋驗證。';

  @override
  String get biometricAuthLockedOut => '裝置驗證已鎖定，請稍後重試。';

  @override
  String get biometricAuthInProgress => '驗證正在進行中。';

  @override
  String get biometricAuthFailedRetry => '驗證失敗，請重試。';

  @override
  String get mnemonicUnavailable => '助記詞不可用。';

  @override
  String get noAssetAvailable => '暫無可用資產。';

  @override
  String get tabActionUnavailable => '標籤操作不可用。';

  @override
  String get loadingAssets => '資產載入中...';

  @override
  String get selfCustodialWallet => '自託管錢包';

  @override
  String get noHskAssetsYet => '暫無 HSK 資產。';

  @override
  String get noSolAssetsYet => '暫無 SOL 資產。';

  @override
  String onlySendAssetsOnNetworkToAddress(Object network) {
    return '請僅向該地址轉入 $network 網絡資產。';
  }

  @override
  String get copyAddress => '複製地址';

  @override
  String get write12WordsHint => '請按順序抄寫這 12 個單詞並離線保存。';

  @override
  String get storePhraseWarning => '請離線保管助記詞，任何拿到助記詞的人都可控制你的錢包資產。';

  @override
  String get verifyRecoveryPhrase => '驗證助記詞';

  @override
  String verifyEnterWordsAtPositions(Object positions) {
    return '繼續前，請填寫第 $positions 個單詞。';
  }

  @override
  String get saving => '儲存中...';

  @override
  String get walletSaveHandlerUnavailable => '錢包儲存處理器不可用，請重試。';

  @override
  String get deleteWalletFailedRetry => '刪除錢包失敗，請重試。';

  @override
  String verifyWordMissing(Object index) {
    return '請輸入第 $index 個單詞。';
  }

  @override
  String verifyWordIncorrect(Object index) {
    return '第 $index 個單詞不正確，請重試。';
  }

  @override
  String wordLabel(Object index) {
    return '第 $index 個單詞';
  }

  @override
  String wordPlaceholder(Object index) {
    return '$index.';
  }

  @override
  String get importing => '匯入中...';

  @override
  String get pleaseEnterAll12MnemonicWords => '請輸入全部 12 個助記詞。';

  @override
  String get invalidMnemonicFormat => '助記詞格式無效，請檢查每個單詞。';

  @override
  String get neverShareRecoveryPhrase => '切勿分享助記詞，任何持有者都可以控制你的錢包資產。';

  @override
  String get reveal => '顯示';

  @override
  String get hide => '隱藏';

  @override
  String withdrawHeader(Object assetName) {
    return '$assetName\n轉賬';
  }

  @override
  String clipboardAddressInvalid(Object network) {
    return '剪貼簿地址不是有效的 $network 地址。';
  }

  @override
  String get noAssetAvailableForWithdraw => '暫無可轉賬資產。';

  @override
  String enterValidRecipientAddress(Object network) {
    return '請輸入有效的 $network 收款地址。';
  }

  @override
  String get enterValidAmount => '請輸入有效金額。';

  @override
  String get amountExceedsBalance => '金額超過可用餘額。';

  @override
  String get withdrawServiceUnavailable => '轉賬服務不可用。';

  @override
  String get withdrawRequestSubmitted => '轉賬請求已提交。';

  @override
  String get withdrawFailedRetry => '轉賬失敗，請重試。';

  @override
  String get kytGuardBlocked => '該地址未通過安全風控校驗，暫不支援轉賬。';

  @override
  String get transferResult => '轉賬結果';

  @override
  String get withdrawResultPendingTitle => '轉賬已提交';

  @override
  String get withdrawResultPendingDescription => '正在等待網絡確認這筆交易。';

  @override
  String get withdrawResultSuccessTitle => '轉賬完成';

  @override
  String get withdrawResultSuccessDescription => '交易已在鏈上確認。';

  @override
  String get withdrawResultFailedTitle => '轉賬失敗';

  @override
  String get withdrawResultFailedDescription => '交易已提交，但鏈上執行失敗。';

  @override
  String get transactionHash => '交易哈希';

  @override
  String get transactionDetails => '交易詳情';

  @override
  String get viewOnExplorer => '在瀏覽器中查看';

  @override
  String get done => '完成';

  @override
  String get copied => '已複製。';

  @override
  String get networkFee => '網絡費';

  @override
  String get estimating => '估算中...';

  @override
  String get amountReceived => '到賬數量';

  @override
  String get withdrawalAmount => '轉賬數量';

  @override
  String get enterSolanaAddress => '請輸入 Solana 地址';

  @override
  String get enterHashKeyAddress => '請輸入 HSK 地址';

  @override
  String enterChainAddress(Object chain) {
    return '請輸入 $chain 地址（0x...）';
  }

  @override
  String onlyUseNetworkForWithdrawal(Object network) {
    return '該轉賬僅支援 $network 網絡。';
  }

  @override
  String get searchDapp => '搜尋 DApp';

  @override
  String get dappDisclaimer => '以下 DApp 的開發與維護與 HashKey 無關。';

  @override
  String get loadFailedRetry => '載入失敗，請重試';

  @override
  String get noMatchingDapp => '未找到匹配的 DApp';

  @override
  String get dappLinkBlocked => '該連結已被攔截。';

  @override
  String get dappLinkVerificationFailed => '該連結無法完成安全校驗，已被攔截。';

  @override
  String get pageLoadFailedRetry => '頁面載入失敗，請檢查網絡後重試。';

  @override
  String get dapp => 'DApp';

  @override
  String get connectWallet => '連接錢包';

  @override
  String get connectWalletSummary => '該網站正在請求存取你的錢包。';

  @override
  String get userRejectedRequest => '用戶已拒絕請求。';

  @override
  String get unsupportedWalletMethod => '不支援的錢包方法。';

  @override
  String get walletRequestFailed => '錢包請求失敗。';

  @override
  String get walletNotTrusted => '該 DApp 尚未被信任。';

  @override
  String get invalidMessagePayload => '消息參數無效。';

  @override
  String get invalidTransactionPayload => '交易參數無效。';

  @override
  String get signMessage => '簽名消息';

  @override
  String get signTransaction => '簽名交易';

  @override
  String get signTransactions => '批量簽名';

  @override
  String get signAndSend => '簽名並發送';

  @override
  String get signMessageSummary => '你將為該 DApp 簽名一條消息。';

  @override
  String get signTransactionSummary => '你將為該 DApp 簽名一筆 Solana 交易。';

  @override
  String get signTransactionsSummary => '你將為該 DApp 批量簽名多筆 Solana 交易。';

  @override
  String get signAndSendSummary => '你將為該 DApp 簽名並發送一筆 Solana 交易。';

  @override
  String get signAndSendSummaryEvm => '你將為該 DApp 發送一筆 EVM 交易。';

  @override
  String approveTokenSpendingTitle(Object token) {
    return '授權 $token';
  }

  @override
  String get approveTokenSpendingTitleUnknown => '授權';

  @override
  String get confirmSwapTitle => '確認兌換';

  @override
  String get contractInteractionSummary => '該交易將與智能合約交互。';

  @override
  String get authorizationToken => '授權代幣';

  @override
  String get authorizationAmount => '授權數量';

  @override
  String get authorizedContractAndMethod => '授權合約 / 方法';

  @override
  String get swapContract => '兌換合約';

  @override
  String get contractAddress => '合約地址';

  @override
  String get method => '方法';

  @override
  String get unknownMethod => '未知方法';

  @override
  String get unlimitedApproval => '無限授權';

  @override
  String unlimitedTokenApproval(Object token) {
    return '無限 $token';
  }

  @override
  String get tokenApprovalWarning => '授權後，該合約可在授權額度內使用你的代幣。';

  @override
  String get unlimitedApprovalWarning => '這是無限授權。該合約可持續使用該代幣，直到你撤銷授權。';

  @override
  String get swapTransactionWarning => '這是兌換交易，請在同意前確認 DApp 報價。';

  @override
  String get switchNetwork => '切換網絡';

  @override
  String get switchNetworkSummary => '該 DApp 正在請求切換你的 EVM 網絡。';

  @override
  String get requestedNetworkNotSupported => '請求的網絡暫不支援。';

  @override
  String get currentWalletNotRequired => '目前錢包不是該交易所需簽名賬戶。';

  @override
  String get invalidSignatureSlot => '交易簽名槽位無效。';

  @override
  String get walletNotConnected => '錢包尚未連接。';

  @override
  String get localWalletUnavailable => '本地錢包不可用。';

  @override
  String get reject => '拒絕';

  @override
  String get approve => '同意';

  @override
  String get messageLabel => '消息';

  @override
  String get transactionsLabel => '交易數';

  @override
  String get recipient => '收款地址';

  @override
  String get reviewRequestDetails => '請在同意前確認以下請求詳情。';

  @override
  String get approveTrustedDappWarning => '僅同意你信任的 DApp 請求。';

  @override
  String messageBytesValue(Object bytes) {
    return '$bytes 字節';
  }

  @override
  String get account => '賬戶';

  @override
  String get registerId => '註冊 ID';

  @override
  String get login => '登入';

  @override
  String get register => '註冊';

  @override
  String walletLabelValue(Object walletId) {
    return '錢包：$walletId';
  }

  @override
  String get homeAuthenticatingWallet => '正在驗證錢包身份...';

  @override
  String get homeLocalWalletCheckFailed => '本地錢包檢查失敗';

  @override
  String get homeAuthFailedRetry => '錢包鑑權失敗，請稍後重試';

  @override
  String get homeNetworkRestrictedSwitchNetworkRetry => '網絡存取受限，請切換網絡後重試';
}
