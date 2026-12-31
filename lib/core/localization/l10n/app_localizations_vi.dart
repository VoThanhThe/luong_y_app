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

  @override
  String get appointmentTabPending => 'Chờ duyệt';

  @override
  String get appointmentTabConfirmed => 'Chờ tiếp nhận';

  @override
  String get appointmentTabCompleted => 'Hoàn tất';

  @override
  String get appointmentTabCancelled => 'Đã hủy';

  @override
  String get appointmentUnpaid => 'Chưa thanh toán';

  @override
  String get appointmentPaid => 'Đã thanh toán';

  @override
  String get appointmentToday => 'Hôm nay';

  @override
  String get appointmentTomorrow => 'Ngày mai';

  @override
  String appointmentDaysLeft(String days) {
    return 'Còn $days ngày';
  }

  @override
  String get appointmentHasResult => 'Có kết quả';

  @override
  String get appointmentWaitingResult => 'Chờ kết quả';

  @override
  String get cancelledByPatient => 'Bạn đã hủy';

  @override
  String get cancelledByClinic => 'Phòng khám từ chối';

  @override
  String get cancelledByExpiry => 'Hết hạn thanh toán';

  @override
  String get cancelledByNoShow => 'Không đến';

  @override
  String get appointmentNoteAwaitingPayment => 'Thanh toán để xác nhận lịch.';

  @override
  String get appointmentNotePending => 'Phòng khám đang xếp bác sĩ cho bạn.';

  @override
  String get appointmentNoteConfirmed =>
      'Đến trước 15 phút, đưa phiếu khám tại quầy.';

  @override
  String appointmentPatient(String name) {
    return 'Người khám: $name';
  }

  @override
  String get appointmentEmpty => 'Chưa có lịch hẹn nào';

  @override
  String get appointmentLoadFailed =>
      'Không tải được lịch hẹn. Vui lòng thử lại.';

  @override
  String get appointmentBookNew => 'Đặt lịch khám';

  @override
  String get appointmentCancel => 'Hủy lịch';

  @override
  String get appointmentPay => 'Thanh toán';

  @override
  String get appointmentReschedule => 'Đổi lịch';

  @override
  String get appointmentTicket => 'Phiếu khám';

  @override
  String get appointmentRebook => 'Đặt lại';

  @override
  String get appointmentViewResult => 'Xem kết quả';

  @override
  String get appointmentDetail => 'Chi tiết lịch hẹn';

  @override
  String get appointmentInformation => 'Thông tin khám';

  @override
  String get appointmentCode => 'Mã phiếu';

  @override
  String get appointmentPatientLabel => 'Người khám';

  @override
  String get appointmentDepartment => 'Chuyên khoa';

  @override
  String get appointmentDoctor => 'Bác sĩ';

  @override
  String get appointmentAnyDoctor => 'Phòng khám sắp xếp bác sĩ';

  @override
  String get appointmentClinic => 'Bệnh viện/Phòng khám';

  @override
  String get appointmentTime => 'Thời gian';

  @override
  String get appointmentSymptoms => 'Tình trạng bệnh';

  @override
  String get appointmentFee => 'Phí khám';

  @override
  String get appointmentResult => 'Kết quả khám';

  @override
  String get appointmentRefunded => 'Tiền khám được hoàn lại.';

  @override
  String get appointmentNotRefunded =>
      'Vui lòng liên hệ phòng khám về tiền khám.';

  @override
  String get gender => 'Giới tính';

  @override
  String get genderMale => 'Nam';

  @override
  String get genderFemale => 'Nữ';

  @override
  String get bookingStepInformation => 'Thông tin';

  @override
  String get bookingStepSchedule => 'Chọn lịch';

  @override
  String get bookingStepReview => 'Kiểm tra';

  @override
  String get bookingStepPayment => 'Thanh toán';

  @override
  String get bookingStepTicket => 'Phiếu khám';

  @override
  String get bookingFor => 'Đặt cho ai?';

  @override
  String get bookingForMe => 'Tôi';

  @override
  String get bookingForOther => 'Người khác';

  @override
  String get bookingFullName => 'Họ và tên';

  @override
  String get bookingFullNameHint => 'Nhập họ và tên người khám';

  @override
  String get bookingFullNameRequired => 'Vui lòng nhập họ và tên';

  @override
  String get bookingBirthDate => 'Ngày sinh';

  @override
  String get bookingBirthDateHint => 'Chọn ngày';

  @override
  String get bookingBirthDateRequired => 'Chọn ngày sinh';

  @override
  String get bookingSymptomsHint => 'Ví dụ: đau vai gáy khoảng một tuần';

  @override
  String get bookingSymptomsRequired => 'Vui lòng mô tả tình trạng bệnh';

  @override
  String get bookingSymptomsTooLong => 'Tối đa 500 ký tự';

  @override
  String get bookingChoose => 'Chọn';

  @override
  String get bookingClinicRequired => 'Vui lòng chọn bệnh viện hoặc phòng khám';

  @override
  String get bookingNextSchedule => 'Tiếp tục chọn lịch';

  @override
  String get bookingNextReview => 'Tiếp tục kiểm tra';

  @override
  String get bookingConfirmAndPay => 'Xác nhận và thanh toán';

  @override
  String get bookingDate => 'Ngày khám';

  @override
  String get bookingHour => 'Giờ khám';

  @override
  String get bookingMorning => 'Buổi sáng';

  @override
  String get bookingAfternoon => 'Buổi chiều';

  @override
  String get bookingFullSlotHint => 'Giờ gạch ngang là đã kín chỗ.';

  @override
  String get bookingNoSlots =>
      'Ngày này không có giờ khám. Vui lòng chọn ngày khác.';

  @override
  String get bookingSelectedTime => 'Lịch đã chọn';

  @override
  String get bookingEdit => 'Sửa';

  @override
  String get bookingCost => 'Chi phí';

  @override
  String get bookingInsuranceNote =>
      'Mang thẻ BHYT hoặc CCCD khi đến khám. Phần BHYT chi trả được tính tại quầy.';

  @override
  String get bookingConsent =>
      'Tôi đồng ý cho phòng khám sử dụng thông tin sức khỏe này để khám bệnh.';

  @override
  String get bookingSlotTaken =>
      'Giờ này vừa có người đặt. Vui lòng chọn giờ khác.';

  @override
  String paymentHoldLeft(String time) {
    return 'Giữ chỗ còn $time';
  }

  @override
  String get paymentScan => 'Quét VietQR để thanh toán';

  @override
  String get paymentSampleQr => 'QR mẫu, không dùng để thanh toán';

  @override
  String get paymentSaveQr => 'Tải mã QR về máy';

  @override
  String get paymentQrSaved => 'Đã lưu mã QR vào thư viện ảnh';

  @override
  String get paymentQrSaveFailed =>
      'Không lưu được mã QR. Hãy kiểm tra quyền truy cập ảnh.';

  @override
  String get paymentBank => 'Ngân hàng';

  @override
  String get paymentAccount => 'Số tài khoản';

  @override
  String get paymentContent => 'Nội dung';

  @override
  String get paymentCopy => 'Chép';

  @override
  String get paymentCopied => 'Đã chép';

  @override
  String get paymentHint =>
      'Giữ đúng nội dung chuyển khoản để được xác nhận tự động.';

  @override
  String get paymentCheck => 'Kiểm tra thanh toán';

  @override
  String get paymentNotReceived =>
      'Chưa nhận được tiền. Vui lòng thử lại sau ít phút.';

  @override
  String get paymentExpired => 'Đã hết thời gian giữ chỗ. Vui lòng đặt lại.';

  @override
  String get ticketTitle => 'PHIẾU KHÁM BỆNH';

  @override
  String get ticketSample => 'Bản mẫu, không có giá trị sử dụng';

  @override
  String get ticketPaidStamp => 'ĐÃ THANH TOÁN';

  @override
  String get ticketShare => 'Tải hoặc chia sẻ PDF';

  @override
  String get ticketShareFailed => 'Không mở được phiếu khám. Vui lòng thử lại.';

  @override
  String get ticketConfirmed => 'Lịch khám đã được xác nhận';

  @override
  String get ticketPending => 'Đã thanh toán, đang chờ xếp bác sĩ';

  @override
  String get ticketPendingHint =>
      'Phiếu khám sẽ có khi phòng khám xác nhận lịch.';

  @override
  String get ticketBackToList => 'Về danh sách lịch hẹn';

  @override
  String get cancelTitle => 'Hủy lịch hẹn này?';

  @override
  String get cancelReasonLabel => 'Lý do hủy';

  @override
  String get cancelReasonBusy => 'Bận việc đột xuất';

  @override
  String get cancelReasonSchedule => 'Muốn đổi ngày hoặc bác sĩ';

  @override
  String get cancelReasonRecovered => 'Đã khỏi bệnh';

  @override
  String get cancelReasonOther => 'Lý do khác';

  @override
  String get cancelWillRefund =>
      'Hủy trước giờ khám ít nhất 24 giờ nên bạn được hoàn toàn bộ.';

  @override
  String get cancelNoRefund =>
      'Còn dưới 24 giờ tới giờ khám nên không tự động hoàn tiền. Vui lòng liên hệ phòng khám.';

  @override
  String get cancelKeep => 'Giữ lịch';

  @override
  String get cancelSuccess => 'Đã hủy lịch hẹn';

  @override
  String get rescheduleHint =>
      'Bạn được đổi lịch 1 lần, trước giờ khám ít nhất 24 giờ.';

  @override
  String get rescheduleCurrent => 'Lịch hiện tại';

  @override
  String get rescheduleConfirm => 'Xác nhận đổi lịch';

  @override
  String get rescheduleSuccess => 'Đã đổi lịch hẹn';

  @override
  String get appointmentNotFound => 'Không tìm thấy lịch hẹn';

  @override
  String get appointmentNotAllowed =>
      'Lịch hẹn này không còn thực hiện được thao tác đó.';

  @override
  String get appointmentInsurance => 'Bảo hiểm y tế';

  @override
  String get insuranceYes => 'Có';

  @override
  String get insuranceNo => 'Không';

  @override
  String get bookingInsuranceRequired => 'Vui lòng chọn có hoặc không';

  @override
  String get weekPrevious => 'Tuần trước';

  @override
  String get weekNext => 'Tuần sau';

  @override
  String bookingDayCount(String count) {
    return 'Đã đặt $count lịch';
  }

  @override
  String get bookingDayCountHint =>
      'Số trong vòng tròn là số lịch bạn đã đặt ngày đó.';

  @override
  String get ticketScanHint => 'Đưa mã này tại quầy tiếp nhận';

  @override
  String get cancelExplainExpiry =>
      'Chưa nhận được thanh toán trong thời gian giữ chỗ.';

  @override
  String get cancelExplainNoShow => 'Bạn không đến khám theo lịch hẹn.';

  @override
  String get cancelExplainUnknown =>
      'Chưa có thông tin lý do. Vui lòng liên hệ phòng khám.';

  @override
  String get clinicSearchHint => 'Tìm tên hoặc khu vực';

  @override
  String get departmentSearchHint => 'Tìm chuyên khoa';

  @override
  String get searchNoResult => 'Không tìm thấy kết quả phù hợp';

  @override
  String get searchClear => 'Xóa từ khóa';

  @override
  String get symptomCheck => 'Kiểm tra triệu chứng';

  @override
  String get symptomCheckHint =>
      'Chưa biết khám khoa nào? Chọn triệu chứng để được gợi ý.';

  @override
  String get symptomSearchHint => 'Tìm triệu chứng';

  @override
  String symptomSelectedCount(String count) {
    return 'Đã chọn $count triệu chứng';
  }

  @override
  String get symptomClearAll => 'Bỏ chọn hết';

  @override
  String get symptomConfirm => 'Xem chuyên khoa phù hợp';

  @override
  String get symptomUrgent =>
      'Bạn chọn dấu hiệu có thể nguy hiểm. Nếu đang nặng hoặc đến đột ngột, hãy gọi 115 hoặc tới cấp cứu ngay, đừng chờ lịch hẹn.';

  @override
  String get symptomResultTitle => 'Chuyên khoa nên khám';

  @override
  String get symptomBestMatch => 'Phù hợp nhất';

  @override
  String get symptomNoMatch =>
      'Chưa gợi ý được chuyên khoa. Vui lòng liên hệ phòng khám.';

  @override
  String get symptomDisclaimer =>
      'Gợi ý chỉ giúp chọn chuyên khoa, không thay cho chẩn đoán của bác sĩ.';

  @override
  String get symptomUseDepartment => 'Chọn chuyên khoa này';

  @override
  String get doctorAnyHint =>
      'Phiếu khám có sau khi phòng khám xếp xong bác sĩ.';

  @override
  String get doctorChosenHint => 'Có phiếu khám ngay sau khi thanh toán.';

  @override
  String get doctorConfirm => 'Xác nhận bác sĩ';
}
