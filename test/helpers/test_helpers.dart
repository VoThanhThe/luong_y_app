import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:luong_y_app/core/di/injector.dart';
import 'package:luong_y_app/core/localization/l10n_extension.dart';
import 'package:luong_y_app/core/storage/app_preferences.dart';
import 'package:luong_y_app/features/appointment/domain/repositories/appointment_repository.dart';
import 'package:luong_y_app/features/auth/domain/entities/auth_session.dart';
import 'package:luong_y_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockAppointmentRepository extends Mock implements AppointmentRepository {}

const testUser = AuthUser(
  id: '1',
  username: '0900000000',
  fullName: 'Người Dùng Test',
  email: 'test@example.com',
  role: 'patient',
);

const testSession = AuthSession(token: 'test-token', user: testUser);

/// JWT giả (chữ ký không hợp lệ), chỉ dùng để kiểm tra việc đọc `exp`.
String fakeJwt({DateTime? expiresAt}) {
  String encode(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  final payload = {
    if (expiresAt != null) 'exp': expiresAt.millisecondsSinceEpoch ~/ 1000,
  };
  return '${encode({'alg': 'none'})}.${encode(payload)}.signature';
}

Future<AppPreferences> createPreferences([
  Map<String, Object> values = const {},
]) async {
  SharedPreferences.setMockInitialValues(values);
  return AppPreferences(await SharedPreferences.getInstance());
}

/// Đăng ký lại toàn bộ DI với bản giả.
Future<void> setUpDependencies({
  required AppPreferences preferences,
  required AuthRepository repository,
}) async {
  await sl.reset();
  configureDependencies(preferences: preferences, authRepository: repository);
}

Widget localizedApp(Widget child, {Locale locale = const Locale('vi')}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );
