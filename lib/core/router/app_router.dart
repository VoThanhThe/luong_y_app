import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/appointment/domain/entities/booking.dart';
import '../../features/appointment/presentation/screens/appointment_detail_screen.dart';
import '../../features/appointment/presentation/screens/appointment_payment_screen.dart';
import '../../features/appointment/presentation/screens/appointment_screen.dart';
import '../../features/appointment/presentation/screens/appointment_ticket_screen.dart';
import '../../features/appointment/presentation/screens/booking_screen.dart';
import '../../features/appointment/presentation/screens/catalog_picker_screen.dart';
import '../../features/appointment/presentation/screens/doctor_picker_screen.dart';
import '../../features/appointment/presentation/screens/reschedule_screen.dart';
import '../../features/appointment/presentation/screens/symptom_check_screen.dart';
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

  // Màn của một lịch hẹn, `id` lấy từ đường dẫn.
  GoRoute appointment(
    String path,
    Widget Function(String id, Object? extra) builder,
  ) => GoRoute(
    path: path,
    parentNavigatorKey: rootKey,
    builder: (_, state) => builder(state.pathParameters['id']!, state.extra),
  );

  // Danh sách chọn truyền qua `extra`; mở thẳng bằng đường dẫn thì về đặt lịch.
  GoRoute catalogPicker(String path, CatalogPickerKind kind) => GoRoute(
    path: path,
    parentNavigatorKey: rootKey,
    redirect: (_, state) =>
        state.extra is CatalogPickerArgs ? null : AppRoutes.booking,
    builder: (_, state) => CatalogPickerScreen(
      kind: kind,
      args: state.extra! as CatalogPickerArgs,
    ),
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
          tab(AppRoutes.appointments, const AppointmentScreen(), [
            // Đứng trước `:id` để "booking" không bị hiểu là mã lịch.
            GoRoute(
              path: 'booking',
              parentNavigatorKey: rootKey,
              builder: (_, state) => BookingScreen(
                // Thông tin sức khoẻ chỉ truyền qua `extra`.
                initialDraft: state.extra is BookingDraft
                    ? state.extra! as BookingDraft
                    : null,
              ),
            ),
            catalogPicker('booking/clinic', CatalogPickerKind.clinic),
            catalogPicker('booking/department', CatalogPickerKind.department),
            GoRoute(
              path: 'booking/doctor',
              parentNavigatorKey: rootKey,
              redirect: (_, state) =>
                  state.extra is DoctorPickerArgs ? null : AppRoutes.booking,
              builder: (_, state) =>
                  DoctorPickerScreen(args: state.extra! as DoctorPickerArgs),
            ),
            GoRoute(
              path: 'booking/symptoms',
              parentNavigatorKey: rootKey,
              redirect: (_, state) =>
                  state.extra is SymptomCheckArgs ? null : AppRoutes.booking,
              builder: (_, state) =>
                  SymptomCheckScreen(args: state.extra! as SymptomCheckArgs),
            ),
            appointment(
              ':id',
              (id, extra) => AppointmentDetailScreen(
                id: id,
                startsCancelling: extra == true,
              ),
            ),
            appointment(
              ':id/payment',
              (id, _) => AppointmentPaymentScreen(id: id),
            ),
            appointment(
              ':id/ticket',
              (id, extra) =>
                  AppointmentTicketScreen(id: id, isNew: extra == true),
            ),
            appointment(':id/reschedule', (id, _) => RescheduleScreen(id: id)),
          ]),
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
