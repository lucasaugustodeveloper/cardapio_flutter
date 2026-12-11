import 'package:cardapio_flutter/core/api_client.dart';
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

  test('attaches bearer token to protected requests', () async {
    final secure = const FlutterSecureStorage();
    final credentials = CredentialStore(secure);
    await credentials.saveAdmin(accessToken: 'access-1', role: 'WAITER');
    final auth = AuthRepository(
      dio: Dio(),
      config: config,
      credentials: credentials,
      cookies: PersistCookieJar(storage: SecureCookieStorage(secure)),
    );
    final client = ApiClient(
      config: config,
      auth: auth,
      credentials: credentials,
      onSessionExpired: () {},
    );
    final adapter = DioAdapter(dio: client.dio);
    adapter.onGet(
      '/orders',
      (server) => server.reply(
        200,
        [],
        headers: {
          'content-type': ['application/json'],
        },
      ),
      headers: {'Authorization': 'Bearer access-1'},
    );

    expect((await client.dio.get<List<dynamic>>('/orders')).data, isEmpty);
  });

  test('maps HTTP and network failures to readable messages', () {
    final error = DioException(
      requestOptions: RequestOptions(path: '/orders'),
      response: Response(
        requestOptions: RequestOptions(path: '/orders'),
        statusCode: 403,
      ),
    );
    expect(ApiFailure.fromDio(error).message, contains('permissão'));
  });

  test('expired session returns to login after one refresh attempt', () async {
    final secure = const FlutterSecureStorage();
    final credentials = CredentialStore(secure);
    await credentials.saveAdmin(accessToken: 'expired', role: 'WAITER');
    final jar = PersistCookieJar(storage: SecureCookieStorage(secure));
    final authDio = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
    authDio.interceptors.add(CookieManager(jar));
    DioAdapter(dio: authDio).onPost(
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
    final auth = AuthRepository(
      dio: authDio,
      config: config,
      credentials: credentials,
      cookies: jar,
    );
    var expiredCalls = 0;
    final client = ApiClient(
      config: config,
      auth: auth,
      credentials: credentials,
      onSessionExpired: () => expiredCalls++,
    );
    DioAdapter(dio: client.dio).onGet(
      '/orders',
      (server) => server.reply(
        401,
        {'message': 'Unauthorized'},
        headers: {
          'content-type': ['application/json'],
        },
      ),
      headers: {'Authorization': 'Bearer expired'},
    );

    await expectLater(
      client.dio.get<List<dynamic>>('/orders'),
      throwsA(isA<DioException>()),
    );
    expect(expiredCalls, 1);
    expect(await credentials.readAdmin(), isNull);
  });

  test('refreshes and retries a protected request once', () async {
    final secure = const FlutterSecureStorage();
    final credentials = CredentialStore(secure);
    await credentials.saveAdmin(accessToken: 'expired', role: 'MANAGER');
    final jar = PersistCookieJar(storage: SecureCookieStorage(secure));
    final authDio = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
    authDio.interceptors.add(CookieManager(jar));
    DioAdapter(dio: authDio).onPost(
      '/auth/refresh',
      (server) => server.reply(200, {
        'accessToken': 'renewed',
        'tokenType': 'Bearer',
        'expiresIn': 900,
      }),
      headers: {'Origin': config.authOrigin},
    );
    final auth = AuthRepository(
      dio: authDio,
      config: config,
      credentials: credentials,
      cookies: jar,
    );
    final client = ApiClient(
      config: config,
      auth: auth,
      credentials: credentials,
      onSessionExpired: () => fail('Session should remain active'),
    );
    final adapter = DioAdapter(dio: client.dio);
    adapter.onGet(
      '/orders',
      (server) => server.reply(401, {'message': 'Unauthorized'}),
      headers: {'Authorization': 'Bearer expired'},
    );
    adapter.onGet(
      '/orders',
      (server) => server.reply(200, []),
      headers: {'Authorization': 'Bearer renewed'},
    );

    expect((await client.dio.get<List<dynamic>>('/orders')).data, isEmpty);
    expect((await credentials.readAdmin())?.accessToken, 'renewed');
  });
}
