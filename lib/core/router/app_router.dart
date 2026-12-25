import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/appointment/appointment_screen.dart';
import '../../features/auth/presentation/pages/change_password_screen.dart';
import '../../features/auth/presentation/pages/forgot_password_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../../features/auth/presentation/pages/reset_password_screen.dart';
import '../../features/auth/presentation/pages/verify_otp_screen.dart';
import '../../features/home/presentation/pages/barcode_scan_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/navigation/main_navigation.dart';
import '../../features/notification/notification_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/utility/app_info_screen.dart';
import '../../features/utility/f_a_q_screen.dart';
import '../../features/utility/utilities_screen.dart';
import '../../shared/widgets/double_back_to_exit.dart';
import '../storage/app_preferences.dart';
import 'app_routes.dart';
import '../../shared/widgets/app_loading.dart';

/// Nơi duy nhất quyết định người dùng được ở màn nào.
/// Trả về `null` khi giữ nguyên [location].
String? resolveRedirect({
  required bool onboardingCompleted,
  required AuthStatus authStatus,
  required String location,
}) {
  String? goTo(String target) => location == target ? null : target;

  if (!onboardingCompleted) return goTo(AppRoutes.onboarding);

  switch (authStatus) {
    case AuthStatus.initializing:
      return goTo(AppRoutes.splash);
    case AuthStatus.unauthenticated:
      return AppRoutes.isAuth(location) ? null : AppRoutes.login;
    case AuthStatus.authenticated:
      final isEntryScreen =
          location == AppRoutes.splash ||
          location == AppRoutes.onboarding ||
          AppRoutes.isAuth(location);
      return isEntryScreen ? AppRoutes.home : null;
  }
}

/// Tạo một lần cho cả vòng đời app; người gọi chịu trách nhiệm `dispose`.
GoRouter createAppRouter({
  required AuthProvider auth,
  required AppPreferences preferences,
}) {
  final rootKey = GlobalKey<NavigatorState>();

  // Màn con của một tab nhưng phủ lên cả thanh điều hướng dưới.
  GoRoute fullScreen(String path, Widget screen) => GoRoute(
    path: path,
    parentNavigatorKey: rootKey,
    builder: (_, _) => screen,
  );

  StatefulShellBranch tab(
    String path,
    Widget screen, [
    List<RouteBase> routes = const [],
  ]) => StatefulShellBranch(
    routes: [GoRoute(path: path, builder: (_, _) => screen, routes: routes)],
  );

  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: AppRoutes.home,
    refreshListenable: auth,
    redirect: (_, state) => resolveRedirect(
      onboardingCompleted: preferences.isOnboardingCompleted,
      authStatus: auth.status,
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, _) =>
            const Scaffold(body: Center(child: AppLoading(size: 72))),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, _) => DoubleBackToExit(
          child: OnboardingScreen(
            onCompleted: () async {
              await preferences.saveOnboardingCompleted();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, _) => const DoubleBackToExit(child: LoginScreen()),
        routes: [
          GoRoute(path: 'register', builder: (_, _) => const RegisterScreen()),
          GoRoute(
            path: 'forgot-password',
            builder: (_, _) => const ForgotPasswordScreen(),
          ),
          GoRoute(
            path: 'verify-otp',
            // Số điện thoại truyền qua `extra` để không lộ trên đường dẫn.
            redirect: (_, state) =>
                state.extra is VerifyOtpArgs ? null : AppRoutes.forgotPassword,
            builder: (_, state) {
              final args = state.extra! as VerifyOtpArgs;
              return VerifyOtpScreen(
                phoneNumber: args.phoneNumber,
                purpose: args.purpose,
              );
            },
          ),
          GoRoute(
            path: 'reset-password',
            builder: (_, _) => const ResetPasswordScreen(),
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) =>
            DoubleBackToExit(child: MainNavigation(navigationShell: shell)),
        // Thứ tự nhánh phải khớp với các mục của BottomNavigationBar.
        branches: [
          tab(AppRoutes.profile, const ProfileScreen()),
          tab(AppRoutes.notifications, const NotificationScreen()),
          tab(AppRoutes.home, const HomeScreen(), [
            fullScreen('scan', const BarcodeScanScreen()),
          ]),
          tab(AppRoutes.appointments, const AppointmentScreen()),
          tab(AppRoutes.utilities, const UtilitiesScreen(), [
            fullScreen('change-password', const ChangePasswordScreen()),
            fullScreen('faq', const FAQScreen()),
            fullScreen('app-info', const AppInfoScreen()),
          ]),
        ],
      ),
    ],
  );
}
