import 'package:cookie_jar/cookie_jar.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureCookieStorage extends Storage {
  const SecureCookieStorage(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  String _key(String key) => 'auth.cookie.$key';

  @override
  Future<void> init(bool persistSession, bool ignoreExpires) async {}

  @override
  Future<String?> read(String key) => _secureStorage.read(key: _key(key));

  @override
  Future<void> write(String key, String value) =>
      _secureStorage.write(key: _key(key), value: value);

  @override
  Future<void> delete(String key) => _secureStorage.delete(key: _key(key));

  @override
  Future<void> deleteAll(List<String> keys) async {
    for (final key in keys) {
      await delete(key);
    }
  }
}
