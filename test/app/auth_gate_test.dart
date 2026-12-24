import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/auth/login_screen.dart';
import 'package:luong_y_app/features/navigation/main_navigation.dart';
import 'package:luong_y_app/features/onboarding/onboarding_screen.dart';
import 'package:luong_y_app/main.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository repository;

  setUp(() {
    repository = MockAuthRepository();
    when(() => repository.restoreSession()).thenAnswer((_) async => null);
    when(
      () => repository.login(
        username: any(named: 'username'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => testSession);
  });

  /// Các tab dùng ảnh mạng; môi trường test luôn trả HTTP 400 cho ảnh.
  void ignoreNetworkImageErrors() {
    final original = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is NetworkImageLoadException) return;
      original?.call(details);
    };
    addTearDown(() => FlutterError.onError = original);
  }

  testWidgets('lần đầu: onboarding → đăng nhập → trang chính', (tester) async {
    final preferences = await createPreferences();
    await tester.pumpWidget(
      MyApp(preferences: preferences, authRepository: repository),
    );
    expect(find.byType(OnboardingScreen), findsOneWidget);

    await tester.tap(find.text('Bắt đầu'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(preferences.isOnboardingCompleted, isTrue);

    await tester.enterText(find.byType(TextFormField).first, '0900000000');
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await tester.pump();
    final button = find.byType(ElevatedButton);
    await tester.ensureVisible(button);
    ignoreNetworkImageErrors();
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(MainNavigation), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });

  testWidgets('đã xem onboarding và chưa có phiên thì vào đăng nhập', (
    tester,
  ) async {
    await tester.pumpWidget(
      MyApp(
        preferences: await createPreferences({'is_onboarding_completed': true}),
        authRepository: repository,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('mở app bằng ngôn ngữ đã lưu', (tester) async {
    await tester.pumpWidget(
      MyApp(
        preferences: await createPreferences({'language': 'en'}),
        authRepository: repository,
      ),
    );
    expect(find.text('Get started'), findsOneWidget);
  });
}
