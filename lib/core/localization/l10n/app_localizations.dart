import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';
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
/// import 'l10n/app_localizations.dart';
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
    Locale('vi'),
    Locale('en'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In vi, this message translates to:
  /// **'Lương Y'**
  String get appName;

  /// No description provided for @appInformation.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin ứng dụng'**
  String get appInformation;

  /// No description provided for @appPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng '**
  String get appPrefix;

  /// No description provided for @appTagline.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng chăm sóc sức khỏe\ndành cho gia đình bạn'**
  String get appTagline;

  /// No description provided for @appVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản: {version}'**
  String appVersion(String version);

  /// No description provided for @buildNumber.
  ///
  /// In vi, this message translates to:
  /// **'Bản dựng: {build}'**
  String buildNumber(String build);

  /// No description provided for @home.
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get home;

  /// No description provided for @profile.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ'**
  String get profile;

  /// No description provided for @notifications.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo'**
  String get notifications;

  /// No description provided for @appointments.
  ///
  /// In vi, this message translates to:
  /// **'Lịch hẹn'**
  String get appointments;

  /// No description provided for @utilities.
  ///
  /// In vi, this message translates to:
  /// **'Tiện ích'**
  String get utilities;

  /// No description provided for @confirm.
  ///
  /// In vi, this message translates to:
  /// **'XÁC NHẬN'**
  String get confirm;

  /// No description provided for @continueAction.
  ///
  /// In vi, this message translates to:
  /// **'TIẾP TỤC'**
  String get continueAction;

  /// No description provided for @done.
  ///
  /// In vi, this message translates to:
  /// **'HOÀN TẤT'**
  String get done;

  /// No description provided for @resend.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lại'**
  String get resend;

  /// No description provided for @seeMore.
  ///
  /// In vi, this message translates to:
  /// **'Xem thêm'**
  String get seeMore;

  /// No description provided for @send.
  ///
  /// In vi, this message translates to:
  /// **'Gửi'**
  String get send;

  /// No description provided for @skip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get skip;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In vi, this message translates to:
  /// **'Nhấn quay lại lần nữa để thoát'**
  String get pressBackAgainToExit;

  /// No description provided for @verify.
  ///
  /// In vi, this message translates to:
  /// **'XÁC THỰC'**
  String get verify;

  /// No description provided for @onboardingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chăm sóc sức khoẻ\ntrong tầm tay.'**
  String get onboardingTitle;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối chăm sóc sức khoẻ mọi lúc, mọi nơi.'**
  String get onboardingSubtitle;

  /// No description provided for @getStarted.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu'**
  String get getStarted;

  /// No description provided for @signIn.
  ///
  /// In vi, this message translates to:
  /// **'ĐĂNG NHẬP'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký'**
  String get signUp;

  /// No description provided for @logOut.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get logOut;

  /// No description provided for @welcomeBack.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng bạn quay trở lại!'**
  String get welcomeBack;

  /// No description provided for @signInSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để quản lý lịch khám và sức khỏe của bạn'**
  String get signInSubtitle;

  /// No description provided for @signInFailed.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập thất bại. Vui lòng kiểm tra thông tin.'**
  String get signInFailed;

  /// No description provided for @invalidServerResponse.
  ///
  /// In vi, this message translates to:
  /// **'Máy chủ trả về dữ liệu không hợp lệ.'**
  String get invalidServerResponse;

  /// No description provided for @connectionFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không thể kết nối. Vui lòng thử lại.'**
  String get connectionFailed;

  /// No description provided for @createAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản mới'**
  String get createAccount;

  /// No description provided for @registerSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký tài khoản thành công!'**
  String get registerSuccess;

  /// No description provided for @registerSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký tài khoản sẽ giúp quý khách sử dụng được đầy đủ các tính năng của bệnh viện Hoàn Mỹ\nThông tin cá nhân của quý khách được bảo mật'**
  String get registerSubtitle;

  /// No description provided for @phoneNumber.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get phoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập số điện thoại của bạn'**
  String get phoneNumberHint;

  /// No description provided for @phoneNumberRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập số điện thoại'**
  String get phoneNumberRequired;

  /// No description provided for @phoneNumberInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại không hợp lệ'**
  String get phoneNumberInvalid;

  /// No description provided for @password.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu của bạn'**
  String get passwordHint;

  /// No description provided for @passwordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu'**
  String get passwordRequired;

  /// No description provided for @passwordCreateHint.
  ///
  /// In vi, this message translates to:
  /// **'Tạo mật khẩu bảo mật'**
  String get passwordCreateHint;

  /// No description provided for @passwordTooWeak.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu chưa đáp ứng đủ tiêu chí bảo mật'**
  String get passwordTooWeak;

  /// No description provided for @confirmPassword.
  ///
  /// In vi, this message translates to:
  /// **'Xác Nhận Mật khẩu'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lại mật khẩu'**
  String get confirmPasswordHint;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng xác nhận lại mật khẩu'**
  String get confirmPasswordRequired;

  /// No description provided for @confirmPasswordIncorrect.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận chưa chính xác'**
  String get confirmPasswordIncorrect;

  /// No description provided for @confirmPasswordMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận chưa khớp'**
  String get confirmPasswordMismatch;

  /// No description provided for @currentPassword.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu hiện tại'**
  String get currentPassword;

  /// No description provided for @currentPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu hiện tại'**
  String get currentPasswordHint;

  /// No description provided for @currentPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu hiện tại'**
  String get currentPasswordRequired;

  /// No description provided for @newPassword.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới'**
  String get newPassword;

  /// No description provided for @newPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mật khẩu mới'**
  String get newPasswordHint;

  /// No description provided for @newPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu mới'**
  String get newPasswordRequired;

  /// No description provided for @newPasswordTooWeak.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới chưa đáp ứng đủ tiêu chí bảo mật'**
  String get newPasswordTooWeak;

  /// No description provided for @newPasswordSameAsCurrent.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu mới phải khác mật khẩu hiện tại'**
  String get newPasswordSameAsCurrent;

  /// No description provided for @confirmNewPassword.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận mật khẩu mới'**
  String get confirmNewPassword;

  /// No description provided for @confirmNewPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lại mật khẩu mới'**
  String get confirmNewPasswordHint;

  /// No description provided for @confirmNewPasswordRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng xác nhận lại mật khẩu mới'**
  String get confirmNewPasswordRequired;

  /// No description provided for @confirmNewPasswordMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận chưa khớp với mật khẩu mới'**
  String get confirmNewPasswordMismatch;

  /// No description provided for @passwordRequirements.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu độ mạnh mật khẩu:'**
  String get passwordRequirements;

  /// No description provided for @newPasswordRequirements.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu độ mạnh mật khẩu mới:'**
  String get newPasswordRequirements;

  /// No description provided for @passwordRuleLength.
  ///
  /// In vi, this message translates to:
  /// **'Độ dài từ 6 đến 19 ký tự'**
  String get passwordRuleLength;

  /// No description provided for @passwordRuleUppercase.
  ///
  /// In vi, this message translates to:
  /// **'Có chứa ít nhất 1 chữ hoa (A-Z)'**
  String get passwordRuleUppercase;

  /// No description provided for @passwordRuleLowercase.
  ///
  /// In vi, this message translates to:
  /// **'Có chứa ít nhất 1 chữ thường (a-z)'**
  String get passwordRuleLowercase;

  /// No description provided for @passwordRuleSpecial.
  ///
  /// In vi, this message translates to:
  /// **'Có chứa ít nhất 1 ký tự đặc biệt (!@#\$...)'**
  String get passwordRuleSpecial;

  /// No description provided for @changePassword.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu'**
  String get changePassword;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mật khẩu hiện tại và tạo mật khẩu mới an toàn hơn cho tài khoản của bạn.'**
  String get changePasswordSubtitle;

  /// No description provided for @changePasswordSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu thành công!'**
  String get changePasswordSuccess;

  /// No description provided for @updatePassword.
  ///
  /// In vi, this message translates to:
  /// **'CẬP NHẬT MẬT KHẨU'**
  String get updatePassword;

  /// No description provided for @forgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập số điện thoại đã đăng ký tài khoản của bạn để nhận mã xác thực khôi phục mật khẩu.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @resetPassword.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lại mật khẩu'**
  String get resetPassword;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng tạo mật khẩu mới cho tài khoản của bạn. Đảm bảo mật khẩu đáp ứng đủ tiêu chuẩn bảo mật.'**
  String get resetPasswordSubtitle;

  /// No description provided for @termsPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Bằng cách nhấn nút Đăng Ký, tôi xác nhận đã đọc và đồng ý các '**
  String get termsPrefix;

  /// No description provided for @termsAndConditions.
  ///
  /// In vi, this message translates to:
  /// **'Điều khoản, Điều kiện'**
  String get termsAndConditions;

  /// No description provided for @termsConjunction.
  ///
  /// In vi, this message translates to:
  /// **' sử dụng và '**
  String get termsConjunction;

  /// No description provided for @privacyPolicy.
  ///
  /// In vi, this message translates to:
  /// **'Chính sách bảo mật'**
  String get privacyPolicy;

  /// No description provided for @verifyOtp.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực mã OTP'**
  String get verifyOtp;

  /// No description provided for @otpCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã OTP'**
  String get otpCode;

  /// No description provided for @otpHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã gồm 6 chữ số'**
  String get otpHint;

  /// No description provided for @otpRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập mã OTP'**
  String get otpRequired;

  /// No description provided for @otpLengthInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Mã OTP phải gồm 6 chữ số'**
  String get otpLengthInvalid;

  /// No description provided for @otpIncorrect.
  ///
  /// In vi, this message translates to:
  /// **'Mã OTP không chính xác. Vui lòng thử lại!'**
  String get otpIncorrect;

  /// No description provided for @otpNotReceived.
  ///
  /// In vi, this message translates to:
  /// **'Không nhận được mã? '**
  String get otpNotReceived;

  /// No description provided for @otpNewMessage.
  ///
  /// In vi, this message translates to:
  /// **'Tin nhắn mới từ Tổng đài'**
  String get otpNewMessage;

  /// No description provided for @otpYourCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã OTP của bạn là: {code}'**
  String otpYourCode(String code);

  /// No description provided for @otpSentToPhone.
  ///
  /// In vi, this message translates to:
  /// **'Mã xác thực (OTP) đã được gửi qua tin nhắn SMS đến số điện thoại\n{phoneNumber}'**
  String otpSentToPhone(String phoneNumber);

  /// No description provided for @quickFill.
  ///
  /// In vi, this message translates to:
  /// **'Điền nhanh'**
  String get quickFill;

  /// No description provided for @goodMorning.
  ///
  /// In vi, this message translates to:
  /// **'Chào buổi sáng'**
  String get goodMorning;

  /// No description provided for @bookAppointment.
  ///
  /// In vi, this message translates to:
  /// **'ĐẶT HẸN KHÁM'**
  String get bookAppointment;

  /// No description provided for @examinationResults.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả khám\nbệnh'**
  String get examinationResults;

  /// No description provided for @healthCheckResults.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả khám\nsức khỏe'**
  String get healthCheckResults;

  /// No description provided for @servicePriceLookup.
  ///
  /// In vi, this message translates to:
  /// **'Tra cứu giá\ndịch vụ'**
  String get servicePriceLookup;

  /// No description provided for @bookingGuide.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn\nđặt khám'**
  String get bookingGuide;

  /// No description provided for @contact.
  ///
  /// In vi, this message translates to:
  /// **'Liên hệ'**
  String get contact;

  /// No description provided for @scheduleHealthCheckup.
  ///
  /// In vi, this message translates to:
  /// **'Đặt lịch kiểm tra\nsức khỏe'**
  String get scheduleHealthCheckup;

  /// No description provided for @network.
  ///
  /// In vi, this message translates to:
  /// **'Mạng lưới'**
  String get network;

  /// No description provided for @newsMedia.
  ///
  /// In vi, this message translates to:
  /// **'Tin tức & Truyền thông'**
  String get newsMedia;

  /// No description provided for @community.
  ///
  /// In vi, this message translates to:
  /// **'Cộng đồng'**
  String get community;

  /// No description provided for @connectWithUs.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối với chúng tôi'**
  String get connectWithUs;

  /// No description provided for @hoanMySaigonHospital.
  ///
  /// In vi, this message translates to:
  /// **'Bệnh viện Hoàn Mỹ Sài Gòn'**
  String get hoanMySaigonHospital;

  /// No description provided for @information.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin'**
  String get information;

  /// No description provided for @accountInformation.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin tài khoản'**
  String get accountInformation;

  /// No description provided for @healthMetrics.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ số sức khoẻ'**
  String get healthMetrics;

  /// No description provided for @medicalRecords.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ khám chữa bệnh'**
  String get medicalRecords;

  /// No description provided for @periodicHealthCheck.
  ///
  /// In vi, this message translates to:
  /// **'Khám sức khoẻ định kỳ'**
  String get periodicHealthCheck;

  /// No description provided for @labResults.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả XN & CLS'**
  String get labResults;

  /// No description provided for @dischargePapers.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ giấy tờ ra viện'**
  String get dischargePapers;

  /// No description provided for @recordSharing.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý chia sẻ hồ sơ'**
  String get recordSharing;

  /// No description provided for @uploadedDocuments.
  ///
  /// In vi, this message translates to:
  /// **'Tài liệu tải lên'**
  String get uploadedDocuments;

  /// No description provided for @examinationQueue.
  ///
  /// In vi, this message translates to:
  /// **'Hàng đợi khám bệnh'**
  String get examinationQueue;

  /// No description provided for @recentBookings.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử đã đặt gần đây'**
  String get recentBookings;

  /// No description provided for @noBookingHistory.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có lịch sử đặt hẹn'**
  String get noBookingHistory;

  /// No description provided for @relativeProfiles.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ người thân'**
  String get relativeProfiles;

  /// No description provided for @addProfile.
  ///
  /// In vi, this message translates to:
  /// **'Thêm hồ sơ'**
  String get addProfile;

  /// No description provided for @noNotificationsYet.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thông báo nào'**
  String get noNotificationsYet;

  /// No description provided for @appointmentsPlaceholder.
  ///
  /// In vi, this message translates to:
  /// **'Màn hình Lịch hẹn'**
  String get appointmentsPlaceholder;

  /// No description provided for @language.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngôn ngữ'**
  String get chooseLanguage;

  /// No description provided for @vietnamese.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt'**
  String get vietnamese;

  /// No description provided for @english.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Anh'**
  String get english;

  /// No description provided for @chinese.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Trung'**
  String get chinese;

  /// No description provided for @loginSecurity.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập và bảo mật'**
  String get loginSecurity;

  /// No description provided for @faq.
  ///
  /// In vi, this message translates to:
  /// **'Các vấn đề thường gặp'**
  String get faq;

  /// No description provided for @onlineSupport.
  ///
  /// In vi, this message translates to:
  /// **'Hỗ trợ trực tuyến'**
  String get onlineSupport;

  /// No description provided for @securityInformation.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin bảo mật'**
  String get securityInformation;

  /// No description provided for @privacyRights.
  ///
  /// In vi, this message translates to:
  /// **'Chính sách quyền riêng tư'**
  String get privacyRights;

  /// No description provided for @termsOfUse.
  ///
  /// In vi, this message translates to:
  /// **'Điều khoản sử dụng'**
  String get termsOfUse;

  /// No description provided for @serviceFeedback.
  ///
  /// In vi, this message translates to:
  /// **'Góp ý dịch vụ'**
  String get serviceFeedback;

  /// No description provided for @feedbackIntro.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ với mình trải nghiệm của bạn nhé'**
  String get feedbackIntro;

  /// No description provided for @feedbackChooseHospital.
  ///
  /// In vi, this message translates to:
  /// **'Giúp mình chọn bệnh viện để lắng nghe ý kiến từ bạn'**
  String get feedbackChooseHospital;

  /// No description provided for @feedbackQuestion.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có hài lòng về dịch vụ của Bệnh viện Hoàn Mỹ Sài Gòn?'**
  String get feedbackQuestion;

  /// No description provided for @feedbackHelpsUs.
  ///
  /// In vi, this message translates to:
  /// **'Đánh giá của bạn giúp chúng tôi cải thiện dịch vụ tốt hơn'**
  String get feedbackHelpsUs;

  /// No description provided for @satisfied.
  ///
  /// In vi, this message translates to:
  /// **'Hài lòng'**
  String get satisfied;

  /// No description provided for @notSatisfied.
  ///
  /// In vi, this message translates to:
  /// **'Không hài lòng'**
  String get notSatisfied;

  /// No description provided for @feedbackLiked.
  ///
  /// In vi, this message translates to:
  /// **'Bạn hài lòng điều gì ở Bệnh viện Hoàn Mỹ Sài Gòn?'**
  String get feedbackLiked;

  /// No description provided for @feedbackDisliked.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không hài lòng điều gì ở Bệnh viện Hoàn Mỹ Sài Gòn?'**
  String get feedbackDisliked;

  /// No description provided for @feedbackShareMore.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có thể chia sẻ thêm?'**
  String get feedbackShareMore;

  /// No description provided for @feedbackSent.
  ///
  /// In vi, this message translates to:
  /// **'Góp ý thành công'**
  String get feedbackSent;

  /// No description provided for @faqSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm FAQs'**
  String get faqSearchHint;

  /// No description provided for @faqBookingTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký khám & đặt lịch'**
  String get faqBookingTitle;

  /// No description provided for @faqBookingHow.
  ///
  /// In vi, this message translates to:
  /// **'1. Làm thế nào để đăng ký khám qua ứng dụng Lương Y?'**
  String get faqBookingHow;

  /// No description provided for @faqBookingChange.
  ///
  /// In vi, this message translates to:
  /// **'2. Tôi có thể thay đổi hoặc hủy lịch khám không?'**
  String get faqBookingChange;

  /// No description provided for @faqBookingConfirmation.
  ///
  /// In vi, this message translates to:
  /// **'3. Khi nào tôi nhận được xác nhận lịch khám?'**
  String get faqBookingConfirmation;

  /// No description provided for @faqPaymentTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thanh toán & bảo hiểm'**
  String get faqPaymentTitle;

  /// No description provided for @faqPaymentOnline.
  ///
  /// In vi, this message translates to:
  /// **'1. Lương Y có hỗ trợ thanh toán trực tuyến trên ứng dụng không?'**
  String get faqPaymentOnline;

  /// No description provided for @faqPaymentInsurance.
  ///
  /// In vi, this message translates to:
  /// **'2. Bệnh viện có hỗ trợ thanh toán qua bảo hiểm y tế không?'**
  String get faqPaymentInsurance;

  /// No description provided for @faqSupportTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sử dụng ứng dụng & hỗ trợ kỹ thuật'**
  String get faqSupportTitle;

  /// No description provided for @faqSupportForgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'1. Tôi quên mật khẩu đăng nhập thì làm sao?'**
  String get faqSupportForgotPassword;

  /// No description provided for @faqSupportContact.
  ///
  /// In vi, this message translates to:
  /// **'2. Cần hỗ trợ kỹ thuật thì liên hệ ai?'**
  String get faqSupportContact;

  /// No description provided for @faqRecordsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Liên kết và xem hồ sơ y tế'**
  String get faqRecordsTitle;

  /// No description provided for @faqRecordsPatientCode.
  ///
  /// In vi, this message translates to:
  /// **'1. Mã bệnh nhân của tôi ở đâu?'**
  String get faqRecordsPatientCode;

  /// No description provided for @faqRecordsLink.
  ///
  /// In vi, this message translates to:
  /// **'2. Làm sao để liên kết hồ sơ y tế của tôi với ứng dụng Lương Y?'**
  String get faqRecordsLink;

  /// No description provided for @faqRecordsLinkFailed.
  ///
  /// In vi, this message translates to:
  /// **'3. Tôi đã nhập mã bệnh nhân nhưng không liên kết được?'**
  String get faqRecordsLinkFailed;

  /// No description provided for @faqAccountTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản'**
  String get faqAccountTitle;

  /// No description provided for @faqAccountForgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'1. Tôi quên mật khẩu thì phải làm sao?'**
  String get faqAccountForgotPassword;

  /// No description provided for @faqAccountRelatives.
  ///
  /// In vi, this message translates to:
  /// **'2. Tôi có thể dùng cùng một tài khoản Lương Y để xem hồ sơ của người thân không?'**
  String get faqAccountRelatives;

  /// No description provided for @faqAccountFee.
  ///
  /// In vi, this message translates to:
  /// **'3. Ứng dụng Lương Y có thu phí không?'**
  String get faqAccountFee;

  /// No description provided for @scanTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quét mã'**
  String get scanTitle;

  /// No description provided for @scanHint.
  ///
  /// In vi, this message translates to:
  /// **'Đưa mã QR hoặc mã vạch vào khung để quét'**
  String get scanHint;

  /// No description provided for @scanSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Quét thành công'**
  String get scanSuccess;

  /// No description provided for @scanNoCodeInImage.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy mã trong ảnh này'**
  String get scanNoCodeInImage;

  /// No description provided for @scanImageCanceled.
  ///
  /// In vi, this message translates to:
  /// **'Đã huỷ chọn ảnh'**
  String get scanImageCanceled;

  /// No description provided for @scanImageFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không đọc được ảnh. Vui lòng thử lại!'**
  String get scanImageFailed;

  /// No description provided for @scanGallery.
  ///
  /// In vi, this message translates to:
  /// **'Thư viện'**
  String get scanGallery;

  /// No description provided for @scanFlash.
  ///
  /// In vi, this message translates to:
  /// **'Đèn flash'**
  String get scanFlash;

  /// No description provided for @scanSwitchCamera.
  ///
  /// In vi, this message translates to:
  /// **'Đổi camera'**
  String get scanSwitchCamera;

  /// No description provided for @scanCameraDenied.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng cần quyền camera để quét mã. Vui lòng bật trong Cài đặt.'**
  String get scanCameraDenied;

  /// No description provided for @scanCameraError.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được camera. Vui lòng thử lại!'**
  String get scanCameraError;

  /// No description provided for @openSettings.
  ///
  /// In vi, this message translates to:
  /// **'Mở Cài đặt'**
  String get openSettings;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @zoomIn.
  ///
  /// In vi, this message translates to:
  /// **'Phóng to'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In vi, this message translates to:
  /// **'Thu nhỏ'**
  String get zoomOut;

  /// No description provided for @changeLanguageSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã chuyển sang ngôn ngữ mới'**
  String get changeLanguageSuccess;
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
      <String>['en', 'vi', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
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
