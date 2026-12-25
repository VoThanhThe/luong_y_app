/// Đường dẫn của mọi màn hình. Màn hình điều hướng qua đây, không viết cứng.
class AppRoutes {
  AppRoutes._();

  static const splash = '/splash';
  static const onboarding = '/onboarding';

  static const login = '/login';
  static const register = '$login/register';
  static const forgotPassword = '$login/forgot-password';
  static const verifyOtp = '$login/verify-otp';
  static const resetPassword = '$login/reset-password';

  static const profile = '/profile';
  static const notifications = '/notifications';
  static const home = '/home';
  static const appointments = '/appointments';
  static const utilities = '/utilities';

  static const barcodeScan = '$home/scan';

  static const changePassword = '$utilities/change-password';
  static const faq = '$utilities/faq';
  static const appInfo = '$utilities/app-info';

  /// Các màn dùng được khi chưa đăng nhập.
  static bool isAuth(String location) =>
      location == login || location.startsWith('$login/');
}
