// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Lương Y';

  @override
  String get appInformation => '应用信息';

  @override
  String get appPrefix => '应用 ';

  @override
  String get appTagline => '守护您家人\n健康的应用';

  @override
  String appVersion(String version) {
    return '版本：$version';
  }

  @override
  String buildNumber(String build) {
    return '构建号：$build';
  }

  @override
  String get home => '首页';

  @override
  String get profile => '个人资料';

  @override
  String get notifications => '通知';

  @override
  String get appointments => '预约';

  @override
  String get utilities => '实用工具';

  @override
  String get confirm => '确认';

  @override
  String get continueAction => '继续';

  @override
  String get done => '完成';

  @override
  String get resend => '重新发送';

  @override
  String get seeMore => '查看更多';

  @override
  String get send => '发送';

  @override
  String get skip => '跳过';

  @override
  String get pressBackAgainToExit => '再按一次返回键退出';

  @override
  String get verify => '验证';

  @override
  String get onboardingTitle => '健康护理，\n触手可及。';

  @override
  String get onboardingSubtitle => '随时随地连接医疗服务。';

  @override
  String get getStarted => '开始';

  @override
  String get signIn => '登录';

  @override
  String get signUp => '注册';

  @override
  String get logOut => '退出登录';

  @override
  String get welcomeBack => '欢迎回来！';

  @override
  String get signInSubtitle => '登录以管理您的预约和健康';

  @override
  String get signInFailed => '登录失败，请检查您的信息。';

  @override
  String get invalidServerResponse => '服务器返回的数据无效。';

  @override
  String get connectionFailed => '无法连接，请重试。';

  @override
  String get createAccount => '创建新账户';

  @override
  String get registerSuccess => '账户注册成功！';

  @override
  String get registerSubtitle => '注册账户后，您可以使用 Hoàn Mỹ 医院的全部功能\n您的个人信息将受到保护';

  @override
  String get phoneNumber => '手机号码';

  @override
  String get phoneNumberHint => '请输入您的手机号码';

  @override
  String get phoneNumberRequired => '请输入手机号码';

  @override
  String get phoneNumberInvalid => '手机号码无效';

  @override
  String get password => '密码';

  @override
  String get passwordHint => '请输入您的密码';

  @override
  String get passwordRequired => '请输入密码';

  @override
  String get passwordCreateHint => '创建安全密码';

  @override
  String get passwordTooWeak => '密码不符合安全要求';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get confirmPasswordHint => '请再次输入密码';

  @override
  String get confirmPasswordRequired => '请确认密码';

  @override
  String get confirmPasswordIncorrect => '确认密码不正确';

  @override
  String get confirmPasswordMismatch => '两次输入的密码不一致';

  @override
  String get currentPassword => '当前密码';

  @override
  String get currentPasswordHint => '请输入当前密码';

  @override
  String get currentPasswordRequired => '请输入当前密码';

  @override
  String get newPassword => '新密码';

  @override
  String get newPasswordHint => '请输入新密码';

  @override
  String get newPasswordRequired => '请输入新密码';

  @override
  String get newPasswordTooWeak => '新密码不符合安全要求';

  @override
  String get newPasswordSameAsCurrent => '新密码必须与当前密码不同';

  @override
  String get confirmNewPassword => '确认新密码';

  @override
  String get confirmNewPasswordHint => '请再次输入新密码';

  @override
  String get confirmNewPasswordRequired => '请确认新密码';

  @override
  String get confirmNewPasswordMismatch => '确认密码与新密码不一致';

  @override
  String get passwordRequirements => '密码强度要求：';

  @override
  String get newPasswordRequirements => '新密码强度要求：';

  @override
  String get passwordRuleLength => '长度为 6 至 19 个字符';

  @override
  String get passwordRuleUppercase => '至少包含 1 个大写字母 (A-Z)';

  @override
  String get passwordRuleLowercase => '至少包含 1 个小写字母 (a-z)';

  @override
  String get passwordRuleSpecial => '至少包含 1 个特殊字符 (!@#\$...)';

  @override
  String get changePassword => '修改密码';

  @override
  String get changePasswordSubtitle => '请输入当前密码，并为您的账户创建更安全的新密码。';

  @override
  String get changePasswordSuccess => '密码修改成功！';

  @override
  String get updatePassword => '更新密码';

  @override
  String get forgotPassword => '忘记密码';

  @override
  String get forgotPasswordSubtitle => '请输入您注册账户时使用的手机号码，以接收找回密码的验证码。';

  @override
  String get resetPassword => '重置密码';

  @override
  String get resetPasswordSubtitle => '请为您的账户创建新密码，并确保其符合安全要求。';

  @override
  String get termsPrefix => '点击“注册”即表示我已阅读并同意';

  @override
  String get termsAndConditions => '条款与条件';

  @override
  String get termsConjunction => '以及';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get verifyOtp => '验证 OTP';

  @override
  String get otpCode => 'OTP 验证码';

  @override
  String get otpHint => '请输入 6 位验证码';

  @override
  String get otpRequired => '请输入 OTP 验证码';

  @override
  String get otpLengthInvalid => 'OTP 验证码必须为 6 位数字';

  @override
  String get otpIncorrect => 'OTP 验证码不正确，请重试！';

  @override
  String get otpNotReceived => '没有收到验证码？';

  @override
  String get otpNewMessage => '来自客服热线的新消息';

  @override
  String otpYourCode(String code) {
    return '您的 OTP 验证码是：$code';
  }

  @override
  String otpSentToPhone(String phoneNumber) {
    return '验证码 (OTP) 已通过短信发送至\n$phoneNumber';
  }

  @override
  String get quickFill => '快速填写';

  @override
  String get goodMorning => '早上好';

  @override
  String get bookAppointment => '预约就诊';

  @override
  String get examinationResults => '就诊\n结果';

  @override
  String get healthCheckResults => '体检\n结果';

  @override
  String get servicePriceLookup => '服务价格\n查询';

  @override
  String get bookingGuide => '预约\n指南';

  @override
  String get contact => '联系';

  @override
  String get scheduleHealthCheckup => '预约\n健康体检';

  @override
  String get network => '网络';

  @override
  String get newsMedia => '新闻与媒体';

  @override
  String get community => '社区';

  @override
  String get connectWithUs => '联系我们';

  @override
  String get hoanMySaigonHospital => 'Hoàn Mỹ Sài Gòn 医院';

  @override
  String get information => '信息';

  @override
  String get accountInformation => '账户信息';

  @override
  String get healthMetrics => '健康指标';

  @override
  String get medicalRecords => '病历档案';

  @override
  String get periodicHealthCheck => '定期体检';

  @override
  String get labResults => '化验与辅助检查结果';

  @override
  String get dischargePapers => '出院文件';

  @override
  String get recordSharing => '档案共享管理';

  @override
  String get uploadedDocuments => '已上传的文件';

  @override
  String get examinationQueue => '候诊队列';

  @override
  String get recentBookings => '最近的预约记录';

  @override
  String get noBookingHistory => '暂无预约记录';

  @override
  String get relativeProfiles => '亲属档案';

  @override
  String get addProfile => '添加档案';

  @override
  String get noNotificationsYet => '暂无通知';

  @override
  String get appointmentsPlaceholder => '预约页面';

  @override
  String get language => '语言';

  @override
  String get chooseLanguage => '选择语言';

  @override
  String get vietnamese => '越南语';

  @override
  String get english => '英语';

  @override
  String get chinese => '中文';

  @override
  String get loginSecurity => '登录与安全';

  @override
  String get faq => '常见问题';

  @override
  String get onlineSupport => '在线支持';

  @override
  String get securityInformation => '安全信息';

  @override
  String get privacyRights => '隐私权政策';

  @override
  String get termsOfUse => '使用条款';

  @override
  String get serviceFeedback => '服务反馈';

  @override
  String get feedbackIntro => '与我们分享您的体验';

  @override
  String get feedbackChooseHospital => '请选择医院，以便我们听取您的意见';

  @override
  String get feedbackQuestion => '您对 Hoàn Mỹ Sài Gòn 医院的服务满意吗？';

  @override
  String get feedbackHelpsUs => '您的反馈有助于我们改进服务';

  @override
  String get satisfied => '满意';

  @override
  String get notSatisfied => '不满意';

  @override
  String get feedbackLiked => '您对 Hoàn Mỹ Sài Gòn 医院的哪些方面感到满意？';

  @override
  String get feedbackDisliked => '您对 Hoàn Mỹ Sài Gòn 医院的哪些方面不满意？';

  @override
  String get feedbackShareMore => '您能多分享一些吗？';

  @override
  String get feedbackSent => '反馈成功';

  @override
  String get faqSearchHint => '搜索常见问题';

  @override
  String get faqBookingTitle => '挂号与预约';

  @override
  String get faqBookingHow => '1. 如何通过 Lương Y 应用挂号？';

  @override
  String get faqBookingChange => '2. 我可以更改或取消预约吗？';

  @override
  String get faqBookingConfirmation => '3. 我什么时候会收到预约确认？';

  @override
  String get faqPaymentTitle => '支付与保险';

  @override
  String get faqPaymentOnline => '1. Lương Y 应用支持在线支付吗？';

  @override
  String get faqPaymentInsurance => '2. 医院支持医疗保险支付吗？';

  @override
  String get faqSupportTitle => '应用使用与技术支持';

  @override
  String get faqSupportForgotPassword => '1. 忘记登录密码怎么办？';

  @override
  String get faqSupportContact => '2. 需要技术支持时应联系谁？';

  @override
  String get faqRecordsTitle => '关联和查看病历';

  @override
  String get faqRecordsPatientCode => '1. 我的患者编号在哪里？';

  @override
  String get faqRecordsLink => '2. 如何将我的病历关联到 Lương Y 应用？';

  @override
  String get faqRecordsLinkFailed => '3. 我已输入患者编号但无法关联？';

  @override
  String get faqAccountTitle => '账户';

  @override
  String get faqAccountForgotPassword => '1. 忘记密码该怎么办？';

  @override
  String get faqAccountRelatives => '2. 我可以用同一个 Lương Y 账户查看亲属的档案吗？';

  @override
  String get faqAccountFee => '3. Lương Y 应用收费吗？';

  @override
  String get scanTitle => '扫码';

  @override
  String get scanHint => '将二维码或条形码放入框内扫描';

  @override
  String get scanSuccess => '扫描成功';

  @override
  String get scanNoCodeInImage => '图片中未找到二维码或条形码';

  @override
  String get scanImageCanceled => '已取消选择图片';

  @override
  String get scanImageFailed => '无法读取图片，请重试！';

  @override
  String get scanGallery => '相册';

  @override
  String get scanFlash => '闪光灯';

  @override
  String get scanSwitchCamera => '切换摄像头';

  @override
  String get scanCameraDenied => '扫码需要相机权限，请在设置中开启。';

  @override
  String get scanCameraError => '无法打开相机，请重试！';

  @override
  String get openSettings => '打开设置';

  @override
  String get retry => '重试';

  @override
  String get zoomIn => '放大';

  @override
  String get zoomOut => '缩小';

  @override
  String get changeLanguageSuccess => '语言已切换';
}
