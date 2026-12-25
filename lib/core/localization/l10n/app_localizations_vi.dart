// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Lương Y';

  @override
  String get appInformation => 'Thông tin ứng dụng';

  @override
  String get appPrefix => 'Ứng dụng ';

  @override
  String get appTagline => 'Ứng dụng chăm sóc sức khỏe\ndành cho gia đình bạn';

  @override
  String appVersion(String version) {
    return 'Phiên bản: $version';
  }

  @override
  String buildNumber(String build) {
    return 'Bản dựng: $build';
  }

  @override
  String get home => 'Trang chủ';

  @override
  String get profile => 'Hồ sơ';

  @override
  String get notifications => 'Thông báo';

  @override
  String get appointments => 'Lịch hẹn';

  @override
  String get utilities => 'Tiện ích';

  @override
  String get confirm => 'XÁC NHẬN';

  @override
  String get continueAction => 'TIẾP TỤC';

  @override
  String get done => 'HOÀN TẤT';

  @override
  String get resend => 'Gửi lại';

  @override
  String get seeMore => 'Xem thêm';

  @override
  String get send => 'Gửi';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get pressBackAgainToExit => 'Nhấn quay lại lần nữa để thoát';

  @override
  String get verify => 'XÁC THỰC';

  @override
  String get onboardingTitle => 'Chăm sóc sức khoẻ\ntrong tầm tay.';

  @override
  String get onboardingSubtitle =>
      'Kết nối chăm sóc sức khoẻ mọi lúc, mọi nơi.';

  @override
  String get getStarted => 'Bắt đầu';

  @override
  String get signIn => 'ĐĂNG NHẬP';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get logOut => 'Đăng xuất';

  @override
  String get welcomeBack => 'Chào mừng bạn quay trở lại!';

  @override
  String get signInSubtitle =>
      'Đăng nhập để quản lý lịch khám và sức khỏe của bạn';

  @override
  String get signInFailed => 'Đăng nhập thất bại. Vui lòng kiểm tra thông tin.';

  @override
  String get invalidServerResponse => 'Máy chủ trả về dữ liệu không hợp lệ.';

  @override
  String get connectionFailed => 'Không thể kết nối. Vui lòng thử lại.';

  @override
  String get createAccount => 'Tạo tài khoản mới';

  @override
  String get registerSuccess => 'Đăng ký tài khoản thành công!';

  @override
  String get registerSubtitle =>
      'Đăng ký tài khoản sẽ giúp quý khách sử dụng được đầy đủ các tính năng của bệnh viện Hoàn Mỹ\nThông tin cá nhân của quý khách được bảo mật';

  @override
  String get phoneNumber => 'Số điện thoại';

  @override
  String get phoneNumberHint => 'Nhập số điện thoại của bạn';

  @override
  String get phoneNumberRequired => 'Vui lòng nhập số điện thoại';

  @override
  String get phoneNumberInvalid => 'Số điện thoại không hợp lệ';

  @override
  String get password => 'Mật khẩu';

  @override
  String get passwordHint => 'Nhập mật khẩu của bạn';

  @override
  String get passwordRequired => 'Vui lòng nhập mật khẩu';

  @override
  String get passwordCreateHint => 'Tạo mật khẩu bảo mật';

  @override
  String get passwordTooWeak => 'Mật khẩu chưa đáp ứng đủ tiêu chí bảo mật';

  @override
  String get confirmPassword => 'Xác Nhận Mật khẩu';

  @override
  String get confirmPasswordHint => 'Nhập lại mật khẩu';

  @override
  String get confirmPasswordRequired => 'Vui lòng xác nhận lại mật khẩu';

  @override
  String get confirmPasswordIncorrect => 'Mật khẩu xác nhận chưa chính xác';

  @override
  String get confirmPasswordMismatch => 'Mật khẩu xác nhận chưa khớp';

  @override
  String get currentPassword => 'Mật khẩu hiện tại';

  @override
  String get currentPasswordHint => 'Nhập mật khẩu hiện tại';

  @override
  String get currentPasswordRequired => 'Vui lòng nhập mật khẩu hiện tại';

  @override
  String get newPassword => 'Mật khẩu mới';

  @override
  String get newPasswordHint => 'Nhập mật khẩu mới';

  @override
  String get newPasswordRequired => 'Vui lòng nhập mật khẩu mới';

  @override
  String get newPasswordTooWeak =>
      'Mật khẩu mới chưa đáp ứng đủ tiêu chí bảo mật';

  @override
  String get newPasswordSameAsCurrent =>
      'Mật khẩu mới phải khác mật khẩu hiện tại';

  @override
  String get confirmNewPassword => 'Xác nhận mật khẩu mới';

  @override
  String get confirmNewPasswordHint => 'Nhập lại mật khẩu mới';

  @override
  String get confirmNewPasswordRequired => 'Vui lòng xác nhận lại mật khẩu mới';

  @override
  String get confirmNewPasswordMismatch =>
      'Mật khẩu xác nhận chưa khớp với mật khẩu mới';

  @override
  String get passwordRequirements => 'Yêu cầu độ mạnh mật khẩu:';

  @override
  String get newPasswordRequirements => 'Yêu cầu độ mạnh mật khẩu mới:';

  @override
  String get passwordRuleLength => 'Độ dài từ 6 đến 19 ký tự';

  @override
  String get passwordRuleUppercase => 'Có chứa ít nhất 1 chữ hoa (A-Z)';

  @override
  String get passwordRuleLowercase => 'Có chứa ít nhất 1 chữ thường (a-z)';

  @override
  String get passwordRuleSpecial =>
      'Có chứa ít nhất 1 ký tự đặc biệt (!@#\$...)';

  @override
  String get changePassword => 'Đổi mật khẩu';

  @override
  String get changePasswordSubtitle =>
      'Vui lòng nhập mật khẩu hiện tại và tạo mật khẩu mới an toàn hơn cho tài khoản của bạn.';

  @override
  String get changePasswordSuccess => 'Đổi mật khẩu thành công!';

  @override
  String get updatePassword => 'CẬP NHẬT MẬT KHẨU';

  @override
  String get forgotPassword => 'Quên mật khẩu';

  @override
  String get forgotPasswordSubtitle =>
      'Vui lòng nhập số điện thoại đã đăng ký tài khoản của bạn để nhận mã xác thực khôi phục mật khẩu.';

  @override
  String get resetPassword => 'Đặt lại mật khẩu';

  @override
  String get resetPasswordSubtitle =>
      'Vui lòng tạo mật khẩu mới cho tài khoản của bạn. Đảm bảo mật khẩu đáp ứng đủ tiêu chuẩn bảo mật.';

  @override
  String get termsPrefix =>
      'Bằng cách nhấn nút Đăng Ký, tôi xác nhận đã đọc và đồng ý các ';

  @override
  String get termsAndConditions => 'Điều khoản, Điều kiện';

  @override
  String get termsConjunction => ' sử dụng và ';

  @override
  String get privacyPolicy => 'Chính sách bảo mật';

  @override
  String get verifyOtp => 'Xác thực mã OTP';

  @override
  String get otpCode => 'Mã OTP';

  @override
  String get otpHint => 'Nhập mã gồm 6 chữ số';

  @override
  String get otpRequired => 'Vui lòng nhập mã OTP';

  @override
  String get otpLengthInvalid => 'Mã OTP phải gồm 6 chữ số';

  @override
  String get otpIncorrect => 'Mã OTP không chính xác. Vui lòng thử lại!';

  @override
  String get otpNotReceived => 'Không nhận được mã? ';

  @override
  String get otpNewMessage => 'Tin nhắn mới từ Tổng đài';

  @override
  String otpYourCode(String code) {
    return 'Mã OTP của bạn là: $code';
  }

  @override
  String otpSentToPhone(String phoneNumber) {
    return 'Mã xác thực (OTP) đã được gửi qua tin nhắn SMS đến số điện thoại\n$phoneNumber';
  }

  @override
  String get quickFill => 'Điền nhanh';

  @override
  String get goodMorning => 'Chào buổi sáng';

  @override
  String get bookAppointment => 'ĐẶT HẸN KHÁM';

  @override
  String get examinationResults => 'Kết quả khám\nbệnh';

  @override
  String get healthCheckResults => 'Kết quả khám\nsức khỏe';

  @override
  String get servicePriceLookup => 'Tra cứu giá\ndịch vụ';

  @override
  String get bookingGuide => 'Hướng dẫn\nđặt khám';

  @override
  String get contact => 'Liên hệ';

  @override
  String get scheduleHealthCheckup => 'Đặt lịch kiểm tra\nsức khỏe';

  @override
  String get network => 'Mạng lưới';

  @override
  String get newsMedia => 'Tin tức & Truyền thông';

  @override
  String get community => 'Cộng đồng';

  @override
  String get connectWithUs => 'Kết nối với chúng tôi';

  @override
  String get hoanMySaigonHospital => 'Bệnh viện Hoàn Mỹ Sài Gòn';

  @override
  String get information => 'Thông tin';

  @override
  String get accountInformation => 'Thông tin tài khoản';

  @override
  String get healthMetrics => 'Chỉ số sức khoẻ';

  @override
  String get medicalRecords => 'Hồ sơ khám chữa bệnh';

  @override
  String get periodicHealthCheck => 'Khám sức khoẻ định kỳ';

  @override
  String get labResults => 'Kết quả XN & CLS';

  @override
  String get dischargePapers => 'Hồ sơ giấy tờ ra viện';

  @override
  String get recordSharing => 'Quản lý chia sẻ hồ sơ';

  @override
  String get uploadedDocuments => 'Tài liệu tải lên';

  @override
  String get examinationQueue => 'Hàng đợi khám bệnh';

  @override
  String get recentBookings => 'Lịch sử đã đặt gần đây';

  @override
  String get noBookingHistory => 'Chưa có lịch sử đặt hẹn';

  @override
  String get relativeProfiles => 'Hồ sơ người thân';

  @override
  String get addProfile => 'Thêm hồ sơ';

  @override
  String get noNotificationsYet => 'Chưa có thông báo nào';

  @override
  String get appointmentsPlaceholder => 'Màn hình Lịch hẹn';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get chooseLanguage => 'Chọn ngôn ngữ';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get english => 'Tiếng Anh';

  @override
  String get chinese => 'Tiếng Trung';

  @override
  String get loginSecurity => 'Đăng nhập và bảo mật';

  @override
  String get faq => 'Các vấn đề thường gặp';

  @override
  String get onlineSupport => 'Hỗ trợ trực tuyến';

  @override
  String get securityInformation => 'Thông tin bảo mật';

  @override
  String get privacyRights => 'Chính sách quyền riêng tư';

  @override
  String get termsOfUse => 'Điều khoản sử dụng';

  @override
  String get serviceFeedback => 'Góp ý dịch vụ';

  @override
  String get feedbackIntro => 'Chia sẻ với mình trải nghiệm của bạn nhé';

  @override
  String get feedbackChooseHospital =>
      'Giúp mình chọn bệnh viện để lắng nghe ý kiến từ bạn';

  @override
  String get feedbackQuestion =>
      'Bạn có hài lòng về dịch vụ của Bệnh viện Hoàn Mỹ Sài Gòn?';

  @override
  String get feedbackHelpsUs =>
      'Đánh giá của bạn giúp chúng tôi cải thiện dịch vụ tốt hơn';

  @override
  String get satisfied => 'Hài lòng';

  @override
  String get notSatisfied => 'Không hài lòng';

  @override
  String get feedbackLiked =>
      'Bạn hài lòng điều gì ở Bệnh viện Hoàn Mỹ Sài Gòn?';

  @override
  String get feedbackDisliked =>
      'Bạn không hài lòng điều gì ở Bệnh viện Hoàn Mỹ Sài Gòn?';

  @override
  String get feedbackShareMore => 'Bạn có thể chia sẻ thêm?';

  @override
  String get feedbackSent => 'Góp ý thành công';

  @override
  String get faqSearchHint => 'Tìm kiếm FAQs';

  @override
  String get faqBookingTitle => 'Đăng ký khám & đặt lịch';

  @override
  String get faqBookingHow =>
      '1. Làm thế nào để đăng ký khám qua ứng dụng Lương Y?';

  @override
  String get faqBookingChange =>
      '2. Tôi có thể thay đổi hoặc hủy lịch khám không?';

  @override
  String get faqBookingConfirmation =>
      '3. Khi nào tôi nhận được xác nhận lịch khám?';

  @override
  String get faqPaymentTitle => 'Thanh toán & bảo hiểm';

  @override
  String get faqPaymentOnline =>
      '1. Lương Y có hỗ trợ thanh toán trực tuyến trên ứng dụng không?';

  @override
  String get faqPaymentInsurance =>
      '2. Bệnh viện có hỗ trợ thanh toán qua bảo hiểm y tế không?';

  @override
  String get faqSupportTitle => 'Sử dụng ứng dụng & hỗ trợ kỹ thuật';

  @override
  String get faqSupportForgotPassword =>
      '1. Tôi quên mật khẩu đăng nhập thì làm sao?';

  @override
  String get faqSupportContact => '2. Cần hỗ trợ kỹ thuật thì liên hệ ai?';

  @override
  String get faqRecordsTitle => 'Liên kết và xem hồ sơ y tế';

  @override
  String get faqRecordsPatientCode => '1. Mã bệnh nhân của tôi ở đâu?';

  @override
  String get faqRecordsLink =>
      '2. Làm sao để liên kết hồ sơ y tế của tôi với ứng dụng Lương Y?';

  @override
  String get faqRecordsLinkFailed =>
      '3. Tôi đã nhập mã bệnh nhân nhưng không liên kết được?';

  @override
  String get faqAccountTitle => 'Tài khoản';

  @override
  String get faqAccountForgotPassword =>
      '1. Tôi quên mật khẩu thì phải làm sao?';

  @override
  String get faqAccountRelatives =>
      '2. Tôi có thể dùng cùng một tài khoản Lương Y để xem hồ sơ của người thân không?';

  @override
  String get faqAccountFee => '3. Ứng dụng Lương Y có thu phí không?';

  @override
  String get scanTitle => 'Quét mã';

  @override
  String get scanHint => 'Đưa mã QR hoặc mã vạch vào khung để quét';

  @override
  String get scanSuccess => 'Quét thành công';

  @override
  String get scanNoCodeInImage => 'Không tìm thấy mã trong ảnh này';

  @override
  String get scanImageCanceled => 'Đã huỷ chọn ảnh';

  @override
  String get scanImageFailed => 'Không đọc được ảnh. Vui lòng thử lại!';

  @override
  String get scanGallery => 'Thư viện';

  @override
  String get scanFlash => 'Đèn flash';

  @override
  String get scanSwitchCamera => 'Đổi camera';

  @override
  String get scanCameraDenied =>
      'Ứng dụng cần quyền camera để quét mã. Vui lòng bật trong Cài đặt.';

  @override
  String get scanCameraError => 'Không mở được camera. Vui lòng thử lại!';

  @override
  String get openSettings => 'Mở Cài đặt';

  @override
  String get retry => 'Thử lại';

  @override
  String get zoomIn => 'Phóng to';

  @override
  String get zoomOut => 'Thu nhỏ';

  @override
  String get changeLanguageSuccess => 'Đã chuyển sang ngôn ngữ mới';
}
