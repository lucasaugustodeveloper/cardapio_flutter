import 'package:cardapio_flutter/core/app_config.dart';
import 'package:cardapio_flutter/core/auth_repository.dart';
import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:cardapio_flutter/core/secure_cookie_storage.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  final config = AppConfig.parse(
    environment: 'development',
    apiBaseUrl: 'https://api.example.com',
    authOrigin: 'https://app.example.com',
  );

  test(
    'login stores role and refresh cookie without storing password',
    () async {
      final secure = const FlutterSecureStorage();
      final jar = PersistCookieJar(storage: SecureCookieStorage(secure));
      final dio = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
      dio.interceptors.add(CookieManager(jar));
      final adapter = DioAdapter(dio: dio);
      adapter.onPost(
        '/auth/login',
        (server) => server.reply(
          200,
          {
            'accessToken': 'access-1',
            'tokenType': 'Bearer',
            'expiresIn': 900,
            'role': 'WAITER',
          },
          headers: {
            'content-type': ['application/json'],
            'set-cookie': ['refresh_token=refresh-1; HttpOnly; Path=/auth'],
          },
        ),
        data: {'email': 'staff@example.com', 'password': 'secret'},
      );
      final repository = AuthRepository(
        dio: dio,
        config: config,
        credentials: CredentialStore(secure),
        cookies: jar,
      );

      final session = await repository.login('staff@example.com', 'secret');

      expect(session.role, 'WAITER');
      expect(
        (await CredentialStore(secure).readAdmin())?.accessToken,
        'access-1',
      );
      expect((await secure.readAll()).values, isNot(contains('secret')));
      expect(
        (await jar.loadForRequest(
          Uri.parse('https://api.example.com/auth/refresh'),
        )).single.value,
        'refresh-1',
      );
    },
  );

  test(
    'refresh sends Origin, rotates cookie and preserves login role',
    () async {
      final secure = const FlutterSecureStorage();
      final jar = PersistCookieJar(storage: SecureCookieStorage(secure));
      await CredentialStore(secure)
          .saveAdmin(accessToken: 'access-1', role: 'KITCHEN');
      await jar.saveFromResponse(
        Uri.parse('https://api.example.com/auth/login'),
        [
          Cookie.fromSetCookieValue(
            'refresh_token=refresh-1; HttpOnly; Path=/auth',
          ),
        ],
      );
      final dio = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
      dio.interceptors.add(CookieManager(jar));
      final adapter = DioAdapter(dio: dio);
      adapter.onPost(
        '/auth/refresh',
        (server) => server.reply(
          200,
          {'accessToken': 'access-2', 'tokenType': 'Bearer', 'expiresIn': 900},
          headers: {
            'content-type': ['application/json'],
            'set-cookie': ['refresh_token=refresh-2; HttpOnly; Path=/auth'],
          },
        ),
        headers: {'Origin': 'https://app.example.com'},
      );
      final repository = AuthRepository(
        dio: dio,
        config: config,
        credentials: CredentialStore(secure),
        cookies: jar,
      );

      final session = await repository.refresh();

      expect(session.role, 'KITCHEN');
      expect(session.accessToken, 'access-2');
      expect(
        (await jar.loadForRequest(
          Uri.parse('https://api.example.com/auth/refresh'),
        )).single.value,
        'refresh-2',
      );
    },
  );

  test(
    'logout sends Origin and removes the admin session and refresh cookie',
    () async {
      final secure = const FlutterSecureStorage();
      final credentials = CredentialStore(secure);
      final jar = PersistCookieJar(storage: SecureCookieStorage(secure));
      await credentials.saveAdmin(accessToken: 'access-1', role: 'OWNER');
      await jar.saveFromResponse(
        Uri.parse('https://api.example.com/auth/login'),
        [
          Cookie.fromSetCookieValue(
            'refresh_token=refresh-1; HttpOnly; Path=/auth',
          ),
        ],
      );
      final dio = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
      dio.interceptors.add(CookieManager(jar));
      DioAdapter(dio: dio).onPost(
        '/auth/logout',
        (server) => server.reply(204, null),
        headers: {'Origin': config.authOrigin},
      );

      await AuthRepository(
        dio: dio,
        config: config,
        credentials: credentials,
        cookies: jar,
      ).logout();

      expect(await credentials.readAdmin(), isNull);
      expect(
        await jar.loadForRequest(
          Uri.parse('https://api.example.com/auth/refresh'),
        ),
        isEmpty,
      );
    },
  );

  test('expired refresh clears the admin session', () async {
    final secure = const FlutterSecureStorage();
    final credentials = CredentialStore(secure);
    final jar = PersistCookieJar(storage: SecureCookieStorage(secure));
    await credentials.saveAdmin(accessToken: 'access-1', role: 'OWNER');
    final dio = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
    dio.interceptors.add(CookieManager(jar));
    DioAdapter(dio: dio).onPost(
      '/auth/refresh',
      (server) => server.reply(
        401,
        {'message': 'Invalid refresh token'},
        headers: {
          'content-type': ['application/json'],
        },
      ),
      headers: {'Origin': config.authOrigin},
    );

    await expectLater(
      AuthRepository(
        dio: dio,
        config: config,
        credentials: credentials,
        cookies: jar,
      ).refresh(),
      throwsA(isA<DioException>()),
    );
    expect(await credentials.readAdmin(), isNull);
  });
}
