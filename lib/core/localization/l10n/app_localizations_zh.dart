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

  @override
  String get appointmentTabPending => '待审核';

  @override
  String get appointmentTabConfirmed => '待接诊';

  @override
  String get appointmentTabCompleted => '已完成';

  @override
  String get appointmentTabCancelled => '已取消';

  @override
  String get appointmentUnpaid => '未付款';

  @override
  String get appointmentPaid => '已付款';

  @override
  String get appointmentToday => '今天';

  @override
  String get appointmentTomorrow => '明天';

  @override
  String appointmentDaysLeft(String days) {
    return '还有$days天';
  }

  @override
  String get appointmentHasResult => '已有结果';

  @override
  String get appointmentWaitingResult => '等待结果';

  @override
  String get cancelledByPatient => '您已取消';

  @override
  String get cancelledByClinic => '诊所已拒绝';

  @override
  String get cancelledByExpiry => '付款超时';

  @override
  String get cancelledByNoShow => '未到诊';

  @override
  String get appointmentNoteAwaitingPayment => '付款后即可确认预约。';

  @override
  String get appointmentNotePending => '诊所正在为您安排医生。';

  @override
  String get appointmentNoteConfirmed => '请提前15分钟到达，并在前台出示就诊单。';

  @override
  String appointmentPatient(String name) {
    return '就诊人：$name';
  }

  @override
  String get appointmentEmpty => '暂无预约';

  @override
  String get appointmentLoadFailed => '无法加载预约，请重试。';

  @override
  String get appointmentBookNew => '预约挂号';

  @override
  String get appointmentCancel => '取消预约';

  @override
  String get appointmentPay => '付款';

  @override
  String get appointmentReschedule => '改期';

  @override
  String get appointmentTicket => '就诊单';

  @override
  String get appointmentRebook => '重新预约';

  @override
  String get appointmentViewResult => '查看结果';

  @override
  String get appointmentDetail => '预约详情';

  @override
  String get appointmentInformation => '就诊信息';

  @override
  String get appointmentCode => '单号';

  @override
  String get appointmentPatientLabel => '就诊人';

  @override
  String get appointmentDepartment => '科室';

  @override
  String get appointmentDoctor => '医生';

  @override
  String get appointmentAnyDoctor => '由诊所安排医生';

  @override
  String get appointmentClinic => '医院/诊所';

  @override
  String get appointmentTime => '时间';

  @override
  String get appointmentSymptoms => '病情描述';

  @override
  String get appointmentFee => '诊费';

  @override
  String get appointmentResult => '就诊结果';

  @override
  String get appointmentRefunded => '诊费将退还。';

  @override
  String get appointmentNotRefunded => '诊费事宜请联系诊所。';

  @override
  String get gender => '性别';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get bookingStepInformation => '信息';

  @override
  String get bookingStepSchedule => '时间';

  @override
  String get bookingStepReview => '核对';

  @override
  String get bookingStepPayment => '付款';

  @override
  String get bookingStepTicket => '就诊单';

  @override
  String get bookingFor => '为谁预约？';

  @override
  String get bookingForMe => '本人';

  @override
  String get bookingForOther => '其他人';

  @override
  String get bookingFullName => '姓名';

  @override
  String get bookingFullNameHint => '请输入就诊人姓名';

  @override
  String get bookingFullNameRequired => '请输入姓名';

  @override
  String get bookingBirthDate => '出生日期';

  @override
  String get bookingBirthDateHint => '选择日期';

  @override
  String get bookingBirthDateRequired => '请选择出生日期';

  @override
  String get bookingSymptomsHint => '例如：颈肩疼痛约一周';

  @override
  String get bookingSymptomsRequired => '请描述病情';

  @override
  String get bookingSymptomsTooLong => '最多500个字符';

  @override
  String get bookingChoose => '请选择';

  @override
  String get bookingClinicRequired => '请选择医院或诊所';

  @override
  String get bookingNextSchedule => '下一步：选择时间';

  @override
  String get bookingNextReview => '下一步：核对信息';

  @override
  String get bookingConfirmAndPay => '确认并付款';

  @override
  String get bookingDate => '就诊日期';

  @override
  String get bookingHour => '就诊时间';

  @override
  String get bookingMorning => '上午';

  @override
  String get bookingAfternoon => '下午';

  @override
  String get bookingFullSlotHint => '划线时间已约满。';

  @override
  String get bookingNoSlots => '当天无可预约时间，请选择其他日期。';

  @override
  String get bookingSelectedTime => '已选时间';

  @override
  String get bookingEdit => '修改';

  @override
  String get bookingCost => '费用';

  @override
  String get bookingInsuranceNote => '就诊时请携带医保卡或身份证，医保部分在前台结算。';

  @override
  String get bookingConsent => '我同意诊所将以上健康信息用于诊疗。';

  @override
  String get bookingSlotTaken => '该时间刚被预约，请选择其他时间。';

  @override
  String paymentHoldLeft(String time) {
    return '保留时间剩余 $time';
  }

  @override
  String get paymentScan => '扫描 VietQR 付款';

  @override
  String get paymentSampleQr => '示例二维码，不可付款';

  @override
  String get paymentSaveQr => '保存二维码';

  @override
  String get paymentQrSaved => '二维码已保存到相册';

  @override
  String get paymentQrSaveFailed => '无法保存二维码，请检查相册权限。';

  @override
  String get paymentBank => '银行';

  @override
  String get paymentAccount => '账号';

  @override
  String get paymentContent => '附言';

  @override
  String get paymentCopy => '复制';

  @override
  String get paymentCopied => '已复制';

  @override
  String get paymentHint => '请勿修改转账附言，以便自动确认。';

  @override
  String get paymentCheck => '查询付款';

  @override
  String get paymentNotReceived => '尚未收到付款，请稍后重试。';

  @override
  String get paymentExpired => '保留时间已过，请重新预约。';

  @override
  String get ticketTitle => '就诊单';

  @override
  String get ticketSample => '示例，无效';

  @override
  String get ticketPaidStamp => '已付款';

  @override
  String get ticketShare => '保存或分享 PDF';

  @override
  String get ticketShareFailed => '无法打开就诊单，请重试。';

  @override
  String get ticketConfirmed => '预约已确认';

  @override
  String get ticketPending => '已付款，正在安排医生';

  @override
  String get ticketPendingHint => '诊所确认后即可查看就诊单。';

  @override
  String get ticketBackToList => '返回预约列表';

  @override
  String get cancelTitle => '取消此预约？';

  @override
  String get cancelReasonLabel => '取消原因';

  @override
  String get cancelReasonBusy => '临时有事';

  @override
  String get cancelReasonSchedule => '想更换日期或医生';

  @override
  String get cancelReasonRecovered => '已康复';

  @override
  String get cancelReasonOther => '其他原因';

  @override
  String get cancelWillRefund => '您提前24小时以上取消，将获全额退款。';

  @override
  String get cancelNoRefund => '距就诊不足24小时，不会自动退款，请联系诊所。';

  @override
  String get cancelKeep => '保留预约';

  @override
  String get cancelSuccess => '预约已取消';

  @override
  String get rescheduleHint => '可改期一次，且须提前至少24小时。';

  @override
  String get rescheduleCurrent => '当前时间';

  @override
  String get rescheduleConfirm => '确认改期';

  @override
  String get rescheduleSuccess => '改期成功';

  @override
  String get appointmentNotFound => '未找到预约';

  @override
  String get appointmentNotAllowed => '此预约已无法执行该操作。';

  @override
  String get appointmentInsurance => '医疗保险';

  @override
  String get insuranceYes => '有';

  @override
  String get insuranceNo => '无';

  @override
  String get bookingInsuranceRequired => '请选择有或无';

  @override
  String get weekPrevious => '上一周';

  @override
  String get weekNext => '下一周';

  @override
  String bookingDayCount(String count) {
    return '已预约 $count 次';
  }

  @override
  String get bookingDayCountHint => '圆圈中的数字表示您当天已有的预约数。';

  @override
  String get ticketScanHint => '请在接待处出示此码';

  @override
  String get cancelExplainExpiry => '保留时段内未收到付款。';

  @override
  String get cancelExplainNoShow => '您未按预约时间到诊。';

  @override
  String get cancelExplainUnknown => '暂无取消原因，请联系诊所。';

  @override
  String get clinicSearchHint => '按名称或地区搜索';

  @override
  String get departmentSearchHint => '搜索科室';

  @override
  String get searchNoResult => '未找到匹配结果';

  @override
  String get searchClear => '清除搜索';

  @override
  String get symptomCheck => '症状自查';

  @override
  String get symptomCheckHint => '不确定挂哪个科？选择症状即可获得建议。';

  @override
  String get symptomSearchHint => '搜索症状';

  @override
  String symptomSelectedCount(String count) {
    return '已选 $count 项';
  }

  @override
  String get symptomClearAll => '全部清除';

  @override
  String get symptomConfirm => '查看匹配科室';

  @override
  String get symptomUrgent => '您选择了可能危险的症状。如症状严重或突然出现，请立即拨打115或前往急诊，不要等待预约。';

  @override
  String get symptomResultTitle => '建议就诊科室';

  @override
  String get symptomBestMatch => '最匹配';

  @override
  String get symptomNoMatch => '暂无法推荐科室，请联系诊所。';

  @override
  String get symptomDisclaimer => '建议仅用于选择科室，不能代替医生诊断。';

  @override
  String get symptomUseDepartment => '选择此科室';

  @override
  String get doctorAnyHint => '诊所安排医生后即可获得就诊单。';

  @override
  String get doctorChosenHint => '付款后立即获得就诊单。';

  @override
  String get doctorConfirm => '确认医生';
}
