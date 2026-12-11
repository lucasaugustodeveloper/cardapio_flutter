import 'package:cardapio_flutter/core/secure_cookie_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test(
    'persists cookies through secure storage and deletes only cookie keys',
    () async {
      final secure = const FlutterSecureStorage();
      final storage = SecureCookieStorage(secure);
      await storage.init(true, false);
      await secure.write(key: 'admin.access_token', value: 'admin');
      await storage.write('api.example.com', 'cookie data');

      expect(
        await SecureCookieStorage(secure).read('api.example.com'),
        'cookie data',
      );
      await storage.deleteAll(['api.example.com']);
      expect(await storage.read('api.example.com'), isNull);
      expect(await secure.read(key: 'admin.access_token'), 'admin');
    },
  );
}
