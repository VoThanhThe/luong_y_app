import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:luong_y_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:luong_y_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_helpers.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

class _MockLocal extends Mock implements AuthLocalDataSource {}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late AuthRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(testSession));

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    repository = AuthRepositoryImpl(remote, local);
    when(() => local.save(any())).thenAnswer((_) async {});
    when(() => local.clear()).thenAnswer((_) async {});
  });

  test('đăng nhập thành công thì lưu phiên', () async {
    when(
      () => remote.login(username: 'u', password: 'p'),
    ).thenAnswer((_) async => testSession);

    expect(await repository.login(username: 'u', password: 'p'), testSession);
    verify(() => local.save(testSession)).called(1);
  });

  test('đăng nhập thất bại thì không lưu gì', () async {
    when(
      () => remote.login(username: 'u', password: 'p'),
    ).thenThrow(const AuthException(AuthErrorType.rejected));

    await expectLater(
      repository.login(username: 'u', password: 'p'),
      throwsA(isA<AuthException>()),
    );
    verifyNever(() => local.save(any()));
  });

  test('khôi phục phiên và đăng xuất dùng dữ liệu ở máy', () async {
    when(() => local.read()).thenAnswer((_) async => testSession);

    expect(await repository.restoreSession(), testSession);
    await repository.logout();

    verify(() => local.clear()).called(1);
    verifyZeroInteractions(remote);
  });
}
