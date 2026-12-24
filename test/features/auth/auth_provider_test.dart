import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:luong_y_app/features/auth/domain/entities/auth_session.dart';
import 'package:luong_y_app/features/auth/providers/auth_provider.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository repository;

  setUp(() {
    repository = MockAuthRepository();
    when(() => repository.restoreSession()).thenAnswer((_) async => null);
    when(() => repository.logout()).thenAnswer((_) async {});
  });

  Future<AuthProvider> createProvider() async {
    final provider = AuthProvider(repository);
    expect(provider.status, AuthStatus.initializing);
    await pumpEventQueue();
    return provider;
  }

  void stubLogin(Future<AuthSession> Function() answer) => when(
    () => repository.login(
      username: any(named: 'username'),
      password: any(named: 'password'),
    ),
  ).thenAnswer((_) => answer());

  test('còn phiên thì vào trạng thái đã đăng nhập', () async {
    when(
      () => repository.restoreSession(),
    ).thenAnswer((_) async => testSession);

    final provider = await createProvider();

    expect(provider.isLoggedIn, isTrue);
    expect(provider.user, testUser);
  });

  test('không có phiên hoặc đọc phiên lỗi thì là chưa đăng nhập', () async {
    expect((await createProvider()).status, AuthStatus.unauthenticated);

    when(
      () => repository.restoreSession(),
    ).thenAnswer((_) async => throw Exception('hỏng'));
    expect((await createProvider()).status, AuthStatus.unauthenticated);
  });

  test(
    'đăng nhập thành công: bật loading, bỏ khoảng trắng ở username',
    () async {
      final completer = Completer<AuthSession>();
      stubLogin(() => completer.future);
      final provider = await createProvider();

      final result = provider.onLogin(
        username: ' 0900000000 ',
        password: ' p ',
      );
      expect(provider.isLoading, isTrue);
      completer.complete(testSession);

      expect(await result, isTrue);
      expect(provider.isLoading, isFalse);
      expect(provider.isLoggedIn, isTrue);
      verify(
        () => repository.login(username: '0900000000', password: ' p '),
      ).called(1);
    },
  );

  test('server từ chối thì giữ câu lỗi của server', () async {
    stubLogin(
      () async =>
          throw const AuthException(AuthErrorType.rejected, 'Sai mật khẩu'),
    );
    final provider = await createProvider();

    expect(await provider.onLogin(username: 'u', password: 'p'), isFalse);
    expect(provider.error?.message, 'Sai mật khẩu');
    expect(provider.isLoading, isFalse);
    expect(provider.isLoggedIn, isFalse);
  });

  test('lỗi khác được coi là lỗi kết nối', () async {
    stubLogin(() async => throw TimeoutException('chậm'));
    final provider = await createProvider();

    await provider.onLogin(username: 'u', password: 'p');

    expect(provider.error?.type, AuthErrorType.network);
  });

  test('đăng xuất xoá phiên và user', () async {
    when(
      () => repository.restoreSession(),
    ).thenAnswer((_) async => testSession);
    final provider = await createProvider();

    await provider.onLogout();

    expect(provider.isLoggedIn, isFalse);
    expect(provider.user, isNull);
    verify(() => repository.logout()).called(1);
  });
}
