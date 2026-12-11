import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StoredAdminSession {
  const StoredAdminSession({required this.accessToken, required this.role});

  final String accessToken;
  final String role;
}

class CredentialStore {
  const CredentialStore(this._storage);

  final FlutterSecureStorage _storage;

  static const _adminTokenKey = 'admin.access_token';
  static const _adminRoleKey = 'admin.role';

  Future<void> saveAdmin({
    required String accessToken,
    required String role,
  }) async {
    await _storage.write(key: _adminTokenKey, value: accessToken);
    await _storage.write(key: _adminRoleKey, value: role);
  }

  Future<StoredAdminSession?> readAdmin() async {
    final token = await _storage.read(key: _adminTokenKey);
    final role = await _storage.read(key: _adminRoleKey);
    if (token == null || token.isEmpty || role == null || role.isEmpty) {
      return null;
    }
    return StoredAdminSession(accessToken: token, role: role);
  }

  Future<void> clearAdmin() async {
    await _storage.delete(key: _adminTokenKey);
    await _storage.delete(key: _adminRoleKey);
  }

  Future<void> saveTracking({required String orderId, required String token}) =>
      _storage.write(key: 'tracking.$orderId', value: token);

  Future<String?> readTracking(String orderId) =>
      _storage.read(key: 'tracking.$orderId');

  Future<void> clearTracking(String orderId) =>
      _storage.delete(key: 'tracking.$orderId');

  Future<void> saveParticipant({
    required String sessionId,
    required String token,
  }) => _storage.write(key: 'participant.$sessionId', value: token);

  Future<String?> readParticipant(String sessionId) =>
      _storage.read(key: 'participant.$sessionId');

  Future<void> clearParticipant(String sessionId) =>
      _storage.delete(key: 'participant.$sessionId');
}
