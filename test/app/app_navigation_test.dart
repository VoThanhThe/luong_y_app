import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:luong_y_app/core/router/app_routes.dart';
import 'package:luong_y_app/core/storage/app_preferences.dart';
import 'package:luong_y_app/features/auth/presentation/pages/change_password_screen.dart';
import 'package:luong_y_app/features/auth/presentation/pages/forgot_password_screen.dart';
import 'package:luong_y_app/features/auth/presentation/pages/login_screen.dart';
import 'package:luong_y_app/features/auth/providers/auth_provider.dart';
import 'package:luong_y_app/features/auth/presentation/pages/register_screen.dart';
import 'package:luong_y_app/features/auth/presentation/pages/reset_password_screen.dart';
import 'package:luong_y_app/features/auth/presentation/pages/verify_otp_screen.dart';
import 'package:luong_y_app/features/home/presentation/pages/barcode_scan_screen.dart';
import 'package:luong_y_app/features/home/presentation/pages/home_screen.dart';
import 'package:luong_y_app/features/navigation/widgets/app_bottom_bar.dart';
import 'package:luong_y_app/features/notification/notification_screen.dart';
import 'package:luong_y_app/features/onboarding/onboarding_screen.dart';
import 'package:luong_y_app/features/utility/app_info_screen.dart';
import 'package:luong_y_app/features/utility/f_a_q_screen.dart';
import 'package:luong_y_app/features/utility/utilities_screen.dart';
import 'package:luong_y_app/main.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_scanner.dart';
import '../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository repository;
  late AppPreferences preferences;

  setUp(() async {
    repository = MockAuthRepository();
    preferences = await createPreferences({'is_onboarding_completed': true});
    when(() => repository.restoreSession()).thenAnswer((_) async => null);
    when(() => repository.logout()).thenAnswer((_) async {});
    when(
      () => repository.login(
        username: any(named: 'username'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => testSession);
  });

  /// Bỏ qua ảnh mạng: môi trường test luôn trả HTTP 400 cho ảnh.
  void ignoreNetworkImageErrors() {
    final original = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      original?.call(details);
    };
    addTearDown(() => FlutterError.onError = original);
  }

  /// Không dùng pumpAndSettle vì một số màn có hiệu ứng chạy liên tục.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> openApp(WidgetTester tester) async {
    ignoreNetworkImageErrors();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await setUpDependencies(preferences: preferences, repository: repository);
    await tester.pumpWidget(const MyApp());
    await settle(tester);
  }

  Future<void> openLoggedIn(WidgetTester tester) async {
    when(
      () => repository.restoreSession(),
    ).thenAnswer((_) async => testSession);
    await openApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
  }

  Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await settle(tester);
  }

  Future<void> logIn(WidgetTester tester) async {
    await tester.enterText(find.byType(TextFormField).first, '0900000000');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await tester.pump();
    await tapAndSettle(tester, find.byType(ElevatedButton));
  }

  AuthProvider authOf(WidgetTester tester, Type screen) =>
      tester.element(find.byType(screen)).read<AuthProvider>();

  group('mở app', () {
    testWidgets('lần đầu: onboarding → đăng nhập → trang chủ', (tester) async {
      preferences = await createPreferences();
      await openApp(tester);
      expect(find.byType(OnboardingScreen), findsOneWidget);

      await tapAndSettle(tester, find.text('Bắt đầu'));
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(preferences.isOnboardingCompleted, isTrue);

      await logIn(tester);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(LoginScreen), findsNothing);
    });

    testWidgets('không có phiên thì vào đăng nhập', (tester) async {
      await openApp(tester);
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('còn phiên thì vào thẳng trang chủ', openLoggedIn);

    testWidgets('dùng ngôn ngữ đã lưu', (tester) async {
      preferences = await createPreferences({'language': 'en'});
      await openApp(tester);
      expect(find.text('Get started'), findsOneWidget);
    });
  });

  group('chưa đăng nhập', () {
    testWidgets('màn đăng nhập không có nút quay lại', (tester) async {
      await openApp(tester);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back), findsNothing);
    });

    testWidgets('mở đăng ký, AuthProvider thay đổi vẫn giữ màn, rồi quay lại', (
      tester,
    ) async {
      await openApp(tester);
      await tapAndSettle(tester, find.text('Đăng ký'));
      expect(find.byType(RegisterScreen), findsOneWidget);

      authOf(tester, RegisterScreen).clearError();
      await settle(tester);
      expect(find.byType(RegisterScreen), findsOneWidget);

      await tapAndSettle(tester, find.byIcon(Icons.arrow_back));
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(RegisterScreen), findsNothing);
    });

    testWidgets('quên mật khẩu → OTP → đặt lại → đăng nhập được', (
      tester,
    ) async {
      await openApp(tester);
      await tapAndSettle(tester, find.text('Quên mật khẩu'));
      await tester.enterText(find.byType(TextFormField), '0911222333');
      await tester.pump(); // có số thì nút Tiếp tục mới bật
      await tapAndSettle(tester, find.text('TIẾP TỤC'));
      expect(find.byType(VerifyOtpScreen), findsOneWidget);
      expect(find.textContaining('0911222333'), findsOneWidget);

      await settle(tester); // đợi toast OTP trượt xuống xong
      await tapAndSettle(tester, find.text('Điền nhanh'));
      expect(find.byType(ResetPasswordScreen), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast OTP tự đóng

      await tester.enterText(find.byType(TextFormField).first, 'Abcdef@1');
      await tester.enterText(find.byType(TextFormField).last, 'Abcdef@1');
      await tapAndSettle(tester, find.text('HOÀN TẤT'));
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('Đổi mật khẩu thành công!'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast tự đóng
      await settle(tester);

      await logIn(tester);
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('back từ đặt lại mật khẩu về nhập số, không về OTP', (
      tester,
    ) async {
      await openApp(tester);
      await tapAndSettle(tester, find.text('Quên mật khẩu'));
      await tester.enterText(find.byType(TextFormField), '0911222333');
      await tester.pump();
      await tapAndSettle(tester, find.text('TIẾP TỤC'));
      await settle(tester);
      await tapAndSettle(tester, find.text('Điền nhanh'));
      expect(find.byType(ResetPasswordScreen), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast OTP tự đóng
      await settle(tester);

      await tapAndSettle(tester, find.byIcon(Icons.arrow_back));
      expect(find.byType(VerifyOtpScreen), findsNothing);
      expect(find.byType(ForgotPasswordScreen), findsOneWidget);
      expect(find.text('0911222333'), findsOneWidget);
    });

    testWidgets('đăng ký → OTP → báo thành công và về đăng nhập', (
      tester,
    ) async {
      await openApp(tester);
      await tapAndSettle(tester, find.text('Đăng ký'));
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), '0911222333');
      await tester.enterText(fields.at(1), 'Abcdef@1');
      await tester.enterText(fields.at(2), 'Abcdef@1');
      await tester.pump();
      await tapAndSettle(tester, find.byType(ElevatedButton));
      expect(find.byType(VerifyOtpScreen), findsOneWidget);

      await settle(tester); // đợi toast OTP trượt xuống xong
      await tapAndSettle(tester, find.text('Điền nhanh'));
      expect(find.byType(ResetPasswordScreen), findsNothing);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(RegisterScreen), findsNothing);
      expect(find.text('Đăng ký tài khoản thành công!'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast tự đóng
      await settle(tester);
    });

    testWidgets('OTP sai thì báo toast lỗi và ở lại', (tester) async {
      await openApp(tester);
      // Máy hẹp: 6 ô phải tự thu nhỏ, không tràn.
      tester.view.physicalSize = const Size(360, 800);
      await settle(tester);
      await tapAndSettle(tester, find.text('Quên mật khẩu'));
      await tester.enterText(find.byType(TextFormField), '0911222333');
      await tester.pump(); // có số thì nút Tiếp tục mới bật
      await tapAndSettle(tester, find.text('TIẾP TỤC'));

      await tapAndSettle(tester, find.text('XÁC THỰC'));
      expect(find.text('Vui lòng nhập mã OTP'), findsOneWidget);

      // Mã thật luôn từ 100000 trở lên nên mã này chắc chắn sai.
      final otpInput = find.descendant(
        of: find.byType(VerifyOtpScreen),
        matching: find.byType(EditableText),
      );
      await tester.enterText(otpInput, '000000');
      await settle(tester);
      expect(
        find.text('Mã OTP không chính xác. Vui lòng thử lại!'),
        findsOneWidget,
      );
      expect(find.byType(VerifyOtpScreen), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast tự đóng
      await settle(tester);

      // Chạm vào ô sau khi sai mã thì về trạng thái trống, sẵn sàng nhập lại.
      final pinField = find.byType(MaterialPinFormField);
      final controller = tester
          .widget<MaterialPinFormField>(pinField)
          .pinController!;
      expect(controller.text, '000000');
      expect(controller.hasError, isTrue);
      await tapAndSettle(tester, pinField);
      expect(controller.text, isEmpty);
      expect(controller.hasError, isFalse);
      expect(controller.hasFocus, isTrue);
      expect(find.text('Vui lòng nhập mã OTP'), findsNothing);

      // Đang nhập dở mà chạm vào thì không bị xoá.
      await tester.enterText(otpInput, '123');
      await tapAndSettle(tester, pinField);
      expect(controller.text, '123');

      // Đang có mã sai mà gửi lại rồi điền nhanh thì vẫn tự xác thực.
      await tester.enterText(otpInput, '000000');
      await tester.pump(const Duration(seconds: 5)); // toast lỗi tự đóng
      await settle(tester);
      await tapAndSettle(tester, find.text('Gửi lại'));
      await tapAndSettle(tester, find.text('Điền nhanh'));
      expect(find.byType(ResetPasswordScreen), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast OTP tự đóng
    });

    testWidgets('vào thẳng OTP mà thiếu số điện thoại thì về quên mật khẩu', (
      tester,
    ) async {
      await openApp(tester);
      tester.element(find.byType(LoginScreen)).go(AppRoutes.verifyOtp);
      await settle(tester);
      expect(find.byType(ForgotPasswordScreen), findsOneWidget);
    });
  });

  group('nút back của Android', () {
    const hint = 'Nhấn quay lại lần nữa để thoát';

    /// Đếm số lần app yêu cầu hệ thống đóng ứng dụng.
    int Function() trackExits(WidgetTester tester) {
      var exits = 0;
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'SystemNavigator.pop') exits++;
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      return () => exits;
    }

    Future<void> pressBack(WidgetTester tester) async {
      await tester.binding.handlePopRoute();
      await settle(tester);
    }

    Future<void> expectDoubleBack(WidgetTester tester) async {
      final exits = trackExits(tester);
      await pressBack(tester);
      expect(find.text(hint), findsOneWidget);
      expect(exits(), 0);

      await pressBack(tester);
      expect(exits(), 1);
      await tester.pump(const Duration(seconds: 3)); // toast tự đóng
    }

    testWidgets('onboarding: bấm hai lần mới thoát', (tester) async {
      preferences = await createPreferences();
      await openApp(tester);
      await expectDoubleBack(tester);
    });

    testWidgets('đăng nhập: màn con đóng trước, rồi mới nhắc thoát', (
      tester,
    ) async {
      final exits = trackExits(tester);
      await openApp(tester);
      await tapAndSettle(tester, find.text('Đăng ký'));
      // Ép màn đăng nhập build lại khi đang bị che.
      authOf(tester, RegisterScreen).clearError();
      await settle(tester);

      await pressBack(tester);
      expect(find.byType(RegisterScreen), findsNothing);
      expect(find.text(hint), findsNothing);
      expect(exits(), 0);

      await expectDoubleBack(tester);
    });

    testWidgets('trong tab: modal và màn con đóng trước, rồi mới nhắc thoát', (
      tester,
    ) async {
      await openLoggedIn(tester);
      await tapAndSettle(tester, find.text('Cài đặt'));

      await tapAndSettle(tester, find.text('Ngôn ngữ'));
      await pressBack(tester);
      expect(find.byType(BottomSheet), findsNothing);

      await tapAndSettle(tester, find.text('Các vấn đề thường gặp'));
      await pressBack(tester);
      expect(find.byType(FAQScreen), findsNothing);
      expect(find.text(hint), findsNothing);

      await expectDoubleBack(tester);
    });
  });

  group('đã đăng nhập', () {
    testWidgets('đủ 4 tab, đúng thứ tự', (tester) async {
      await openLoggedIn(tester);
      final bar = find.byType(AppBottomBar);
      final router = GoRouter.of(tester.element(bar));

      for (final (label, path) in [
        ('Hồ sơ', AppRoutes.profile),
        ('Lịch hẹn', AppRoutes.appointments),
        ('Cài đặt', AppRoutes.utilities),
        ('Trang chủ', AppRoutes.home),
      ]) {
        await tester.tap(find.descendant(of: bar, matching: find.text(label)));
        await settle(tester);
        expect(router.state.matchedLocation, path);
      }
    });

    testWidgets('màn con của Cài đặt che thanh dưới và quay lại đúng tab', (
      tester,
    ) async {
      await openLoggedIn(tester);
      await tapAndSettle(tester, find.text('Cài đặt'));

      for (final (label, screen) in [
        ('Đăng nhập và bảo mật', ChangePasswordScreen),
        ('Các vấn đề thường gặp', FAQScreen),
        ('Thông tin ứng dụng', AppInfoScreen),
      ]) {
        await tapAndSettle(tester, find.text(label));
        expect(find.byType(screen), findsOneWidget);
        expect(find.byType(AppBottomBar), findsNothing);

        await tapAndSettle(tester, find.byIcon(Icons.arrow_back));
        expect(find.byType(screen), findsNothing);
        expect(find.byType(UtilitiesScreen), findsOneWidget);
      }
    });

    testWidgets('mở Thông báo từ nút bên phải nút quét mã', (tester) async {
      await openLoggedIn(tester);
      final bell = find.byIcon(Icons.notifications_outlined).hitTestable();
      final scan = find.byIcon(Icons.qr_code_scanner).hitTestable();
      expect(tester.getCenter(bell).dx, greaterThan(tester.getCenter(scan).dx));
      await tester.tap(bell);
      await settle(tester);
      expect(find.byType(NotificationScreen), findsOneWidget);
      expect(find.byType(AppBottomBar), findsNothing);

      await tester.tap(find.byIcon(Icons.arrow_back));
      await settle(tester);
      expect(find.byType(NotificationScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('mở màn quét mã từ Trang chủ rồi quay lại', (tester) async {
      MobileScannerPlatform.instance = FakeScanner();
      await openLoggedIn(tester);
      // Thanh trên có nút quét chỉ hiện sau khi cuộn xuống.
      await tester.drag(
        find.byType(SingleChildScrollView).first,
        const Offset(0, -400),
      );
      await settle(tester);
      // Trang chủ có hai nút quét, nút ở thanh trên đang che nút còn lại.
      await tester.tap(find.byIcon(Icons.qr_code_scanner).hitTestable().first);
      await settle(tester);
      expect(find.byType(BarcodeScanScreen), findsOneWidget);
      expect(find.byType(AppBottomBar), findsNothing);

      await tester.tap(find.byIcon(Icons.arrow_back));
      await settle(tester);
      expect(find.byType(BarcodeScanScreen), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('đổi mật khẩu xong thì báo thành công và về Cài đặt', (
      tester,
    ) async {
      await openLoggedIn(tester);
      await tapAndSettle(tester, find.text('Cài đặt'));
      await tapAndSettle(tester, find.text('Đăng nhập và bảo mật'));
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Oldpass@1');
      await tester.enterText(fields.at(1), 'Abcdef@1');
      await tester.enterText(fields.at(2), 'Abcdef@1');
      await tester.pump();
      await tapAndSettle(tester, find.byType(ElevatedButton));
      expect(find.byType(ChangePasswordScreen), findsNothing);
      expect(find.byType(UtilitiesScreen), findsOneWidget);
      expect(find.text('Đổi mật khẩu thành công!'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5)); // toast tự đóng
      await settle(tester);
    });

    testWidgets('modal ngôn ngữ che thanh dưới, xác nhận xong vẫn ở Cài đặt', (
      tester,
    ) async {
      await openLoggedIn(tester);
      await tapAndSettle(tester, find.text('Cài đặt'));
      await tapAndSettle(tester, find.text('Ngôn ngữ'));
      final screen = tester.getRect(find.byType(MaterialApp));
      expect(tester.getRect(find.byType(BottomSheet)).bottom, screen.bottom);

      await tapAndSettle(tester, find.text('Tiếng Anh'));
      await tapAndSettle(tester, find.text('XÁC NHẬN'));

      expect(find.byType(BottomSheet), findsNothing);
      expect(find.byType(UtilitiesScreen), findsOneWidget);
      expect(find.text('Log out'), findsOneWidget);
    });

    testWidgets('gửi góp ý xong hiện toast', (tester) async {
      await openLoggedIn(tester);
      await tapAndSettle(tester, find.text('Cài đặt'));
      await tapAndSettle(tester, find.text('Góp ý dịch vụ'));
      await tapAndSettle(
        tester,
        find
            .descendant(
              of: find.byType(BottomSheet),
              matching: find.text('Bệnh viện Hoàn Mỹ Sài Gòn'),
            )
            .first,
      );
      await tapAndSettle(tester, find.text('HÀI LÒNG'));
      await tapAndSettle(tester, find.text('GỬI'));
      expect(find.text('Góp ý thành công'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await settle(tester);
    });

    testWidgets('bấm Đăng xuất thì xoá phiên và về đăng nhập', (tester) async {
      await openLoggedIn(tester);
      await tapAndSettle(tester, find.text('Cài đặt'));
      await tapAndSettle(tester, find.text('Đăng xuất'));
      verify(() => repository.logout()).called(1);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(UtilitiesScreen), findsNothing);
    });

    testWidgets('mất phiên thì bị đưa về đăng nhập', (tester) async {
      await openLoggedIn(tester);
      await authOf(tester, HomeScreen).onLogout();
      await settle(tester);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);
    });
  });
}
