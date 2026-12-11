import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';

import 'api_models.dart';
import 'app_config.dart';
import 'credential_store.dart';

class AuthRepository {
  const AuthRepository({
    required this.dio,
    required this.config,
    required this.credentials,
    required this.cookies,
  });

  final Dio dio;
  final AppConfig config;
  final CredentialStore credentials;
  final CookieJar cookies;

  Future<StoredAdminSession> login(String email, String password) async {
    final response = await dio.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    final auth = AuthResponse.fromJson(response.data!);
    final role = auth.role;
    if (auth.tokenType != 'Bearer' ||
        role == null ||
        !{'OWNER', 'MANAGER', 'WAITER', 'KITCHEN'}.contains(role)) {
      throw const FormatException('Resposta de login inválida.');
    }
    await credentials.saveAdmin(accessToken: auth.accessToken, role: role);
    return StoredAdminSession(accessToken: auth.accessToken, role: role);
  }

  Future<StoredAdminSession> refresh() async {
    final previous = await credentials.readAdmin();
    if (previous == null) {
      throw const FormatException('Sessão administrativa ausente.');
    }
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '/auth/refresh',
        options: Options(headers: {'Origin': config.authOrigin}),
      );
      final auth = AuthResponse.fromJson(response.data!);
      if (auth.tokenType != 'Bearer') {
        throw const FormatException('Resposta de refresh inválida.');
      }
      await credentials.saveAdmin(
        accessToken: auth.accessToken,
        role: previous.role,
      );
      return StoredAdminSession(
        accessToken: auth.accessToken,
        role: previous.role,
      );
    } on DioException catch (error) {
      if (error.response?.statusCode == 401) await clearSession();
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await dio.post<void>(
        '/auth/logout',
        options: Options(headers: {'Origin': config.authOrigin}),
      );
    } finally {
      await clearSession();
    }
  }

  Future<void> clearSession() async {
    await credentials.clearAdmin();
    await cookies.deleteAll();
  }
}
