import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:luong_y_app/features/auth/data/datasources/auth_remote_data_source.dart';

AuthRemoteDataSource _source(Object? body, {int status = 200}) =>
    AuthRemoteDataSource(
      MockClient(
        (_) async => http.Response.bytes(
          utf8.encode(body is String ? body : jsonEncode(body)),
          status,
          headers: {'content-type': 'application/json; charset=utf-8'},
        ),
      ),
    );

Matcher _authError(AuthErrorType type, [String? message]) => throwsA(
  isA<AuthException>()
      .having((e) => e.type, 'type', type)
      .having((e) => e.message, 'message', message),
);

void main() {
  const success = {
    'status': true,
    'data': {
      'token': 'abc',
      'user': {'id': 7, 'username': '0900000000', 'fullName': 'Test'},
    },
  };

  Future<void> login(AuthRemoteDataSource source) =>
      source.login(username: 'u', password: 'p');

  test('gửi đúng body và đọc được token, user', () async {
    late http.Request request;
    final source = AuthRemoteDataSource(
      MockClient((r) async {
        request = r;
        return http.Response(jsonEncode(success), 200);
      }),
    );

    final session = await source.login(username: '0900000000', password: 'p');

    expect(request.method, 'POST');
    expect(request.url.path, '/users/authenticate');
    expect(jsonDecode(request.body), {
      'username': '0900000000',
      'password': 'p',
      'fromPlatform': 'app',
    });
    expect(session.token, 'abc');
    expect(session.user.id, '7');
    expect(session.user.fullName, 'Test');
  });

  test('chấp nhận success: true thay cho status: true', () async {
    final body = {'success': true, 'data': success['data']};
    await expectLater(login(_source(body)), completes);
  });

  test('HTTP 200 nhưng status false thì báo lỗi kèm câu của server', () {
    expect(
      login(_source({'status': false, 'message': 'Sai mật khẩu'})),
      _authError(AuthErrorType.rejected, 'Sai mật khẩu'),
    );
  });

  test('không có message thì lấy msg', () {
    expect(
      login(_source({'msg': 'Tài khoản bị khoá'}, status: 401)),
      _authError(AuthErrorType.rejected, 'Tài khoản bị khoá'),
    );
  });

  test('server không trả câu lỗi thì message null để UI tự dịch', () {
    expect(
      login(_source({'status': false}, status: 500)),
      _authError(AuthErrorType.rejected),
    );
  });

  test('thiếu token hoặc user thì coi là thất bại', () {
    expect(
      login(
        _source({
          'status': true,
          'data': {'token': 'abc'},
        }),
      ),
      _authError(AuthErrorType.rejected),
    );
  });

  test('phản hồi không phải JSON', () {
    expect(
      login(_source('<html>', status: 502)),
      _authError(AuthErrorType.invalidResponse),
    );
  });
}
