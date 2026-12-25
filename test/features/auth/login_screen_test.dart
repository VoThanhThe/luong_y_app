import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:luong_y_app/features/auth/presentation/pages/login_screen.dart';
import 'package:luong_y_app/features/auth/providers/auth_provider.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import '../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository repository;

  setUp(() {
    repository = MockAuthRepository();
    when(() => repository.restoreSession()).thenAnswer((_) async => null);
  });

  Future<void> submit(
    WidgetTester tester, {
    required String phone,
    Locale locale = const Locale('vi'),
  }) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(repository),
        child: localizedApp(const LoginScreen(), locale: locale),
      ),
    );
    await tester.enterText(find.byType(TextFormField).first, phone);
    await tester.enterText(find.byType(TextFormField).last, 'secret');
    await tester.pump();
    final button = find.byType(ElevatedButton);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  void stubError(AuthException error) => when(
    () => repository.login(
      username: any(named: 'username'),
      password: any(named: 'password'),
    ),
  ).thenThrow(error);

  testWidgets('số điện thoại ngắn thì báo lỗi, không gọi API', (tester) async {
    await submit(tester, phone: '0900');

    expect(find.text('Số điện thoại không hợp lệ'), findsOneWidget);
    verifyNever(
      () => repository.login(
        username: any(named: 'username'),
        password: any(named: 'password'),
      ),
    );
  });

  testWidgets('hiện câu lỗi của server nếu có', (tester) async {
    stubError(const AuthException(AuthErrorType.rejected, 'Sai mật khẩu'));
    await submit(tester, phone: '0900000000');
    expect(find.text('Sai mật khẩu'), findsOneWidget);
  });

  testWidgets('lỗi của app được dịch theo ngôn ngữ', (tester) async {
    stubError(const AuthException(AuthErrorType.network));
    await submit(tester, phone: '0900000000', locale: const Locale('en'));
    expect(find.text('Unable to connect. Please try again.'), findsOneWidget);
  });
}
