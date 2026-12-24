import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/core/router/app_router.dart';
import 'package:luong_y_app/core/router/app_routes.dart';
import 'package:luong_y_app/features/auth/providers/auth_provider.dart';

void main() {
  String? redirect(
    String location, {
    bool onboarded = true,
    AuthStatus status = AuthStatus.unauthenticated,
  }) => resolveRedirect(
    onboardingCompleted: onboarded,
    authStatus: status,
    location: location,
  );

  test('chưa xem onboarding thì luôn về onboarding', () {
    for (final status in AuthStatus.values) {
      expect(
        redirect(AppRoutes.home, onboarded: false, status: status),
        AppRoutes.onboarding,
      );
      expect(
        redirect(AppRoutes.onboarding, onboarded: false, status: status),
        isNull,
      );
    }
  });

  test('đang khôi phục phiên thì ở màn chờ', () {
    const status = AuthStatus.initializing;
    expect(redirect(AppRoutes.home, status: status), AppRoutes.splash);
    expect(redirect(AppRoutes.splash, status: status), isNull);
  });

  test('chưa đăng nhập chỉ vào được các màn auth', () {
    for (final location in [
      AppRoutes.login,
      AppRoutes.register,
      AppRoutes.forgotPassword,
      AppRoutes.verifyOtp,
      AppRoutes.resetPassword,
    ]) {
      expect(redirect(location), isNull, reason: location);
    }
    for (final location in [
      AppRoutes.splash,
      AppRoutes.home,
      AppRoutes.profile,
      AppRoutes.changePassword,
      '/login-gia-mao',
    ]) {
      expect(redirect(location), AppRoutes.login, reason: location);
    }
  });

  test('đã đăng nhập thì rời màn auth, giữ nguyên các màn khác', () {
    const status = AuthStatus.authenticated;
    for (final location in [
      AppRoutes.splash,
      AppRoutes.onboarding,
      AppRoutes.login,
      AppRoutes.register,
    ]) {
      expect(redirect(location, status: status), AppRoutes.home);
    }
    expect(redirect(AppRoutes.appInfo, status: status), isNull);
  });
}
