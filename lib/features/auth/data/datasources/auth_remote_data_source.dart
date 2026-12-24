import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/auth_session.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._client);
  final http.Client _client;
  static final _endpoint = Uri.parse(
    'https://apis-dev.xheroapp.com/users/authenticate',
  );

  Future<AuthSession> login({
    required String username,
    required String password,
  }) async {
    final response = await _client
        .post(
          _endpoint,
          headers: const {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode({
            'username': username,
            'password': password,
            'fromPlatform': 'app',
          }),
        )
        .timeout(const Duration(seconds: 20));
    Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const AuthException(AuthErrorType.invalidResponse);
    }
    final data = body['data'];
    final ok =
        response.statusCode >= 200 &&
        response.statusCode < 300 &&
        (body['status'] == true || body['success'] == true);
    if (!ok ||
        data is! Map<String, dynamic> ||
        data['token'] is! String ||
        data['user'] is! Map<String, dynamic>) {
      throw AuthException(
        AuthErrorType.rejected,
        (body['message'] ?? body['msg'])?.toString(),
      );
    }
    return AuthSession(
      token: data['token'] as String,
      user: AuthUser.fromJson(data['user'] as Map<String, dynamic>),
    );
  }
}

enum AuthErrorType { rejected, invalidResponse, network }

class AuthException implements Exception {
  const AuthException(this.type, [this.message]);
  final AuthErrorType type;

  /// Câu lỗi do server trả về, nếu có. UI tự dịch theo [type] khi thiếu.
  final String? message;
  @override
  String toString() => 'AuthException(${type.name}): ${message ?? ''}';
}
