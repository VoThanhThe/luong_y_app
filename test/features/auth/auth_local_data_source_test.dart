import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luong_y_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:luong_y_app/features/auth/domain/entities/auth_session.dart';

import '../../helpers/test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storage = FlutterSecureStorage();
  late AuthLocalDataSource source;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    source = AuthLocalDataSource(storage);
  });

  Future<void> saveToken(String token) =>
      source.save(AuthSession(token: token, user: testUser));

  test('chưa lưu gì thì không có phiên', () async {
    expect(await source.read(), isNull);
  });

  test('đọc lại được phiên còn hạn', () async {
    final token = fakeJwt(
      expiresAt: DateTime.now().add(const Duration(hours: 1)),
    );
    await saveToken(token);

    final session = await source.read();

    expect(session?.token, token);
    expect(session?.user.toJson(), testUser.toJson());
  });

  test('token quá hạn thì xoá phiên', () async {
    await saveToken(
      fakeJwt(expiresAt: DateTime.now().subtract(const Duration(minutes: 1))),
    );

    expect(await source.read(), isNull);
    expect(await storage.readAll(), isEmpty);
  });

  test('token không phải JWT vẫn dùng được vì không biết hạn', () async {
    await saveToken('opaque-token');
    expect((await source.read())?.token, 'opaque-token');
  });

  test('dữ liệu user hỏng thì xoá phiên', () async {
    FlutterSecureStorage.setMockInitialValues({
      'auth.access_token': 'opaque-token',
      'auth.user': 'không phải json',
    });

    expect(await source.read(), isNull);
    expect(await storage.readAll(), isEmpty);
  });

  test('clear xoá cả token lẫn user', () async {
    await saveToken('opaque-token');
    await source.clear();
    expect(await storage.readAll(), isEmpty);
  });
}
