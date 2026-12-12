import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StoredAdminSession {
  const StoredAdminSession({required this.accessToken, required this.role});

  final String accessToken;
  final String role;
}

class StoredTableParticipation {
  const StoredTableParticipation({
    required this.sessionId,
    required this.participantId,
    required this.token,
  });

  final String sessionId;
  final String participantId;
  final String token;
}

class CredentialStore {
  const CredentialStore(this._storage);

  final FlutterSecureStorage _storage;

  static const _adminTokenKey = 'admin.access_token';
  static const _adminRoleKey = 'admin.role';
  static const _latestTableTokenKey = 'table.latest_token';

  Future<void> saveLatestTableToken(String token) =>
      _storage.write(key: _latestTableTokenKey, value: token);

  Future<String?> readLatestTableToken() async {
    final token = await _storage.read(key: _latestTableTokenKey);
    return token == null || token.isEmpty ? null : token;
  }

  Future<void> clearLatestTableToken(String token) async {
    if (await readLatestTableToken() == token) {
      await _storage.delete(key: _latestTableTokenKey);
    }
  }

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

  Future<void> saveTracking({
    required String orderId,
    required String token,
  }) async {
    await _storage.write(key: 'tracking.$orderId', value: token);
    await _storage.write(key: 'tracking.latest_order_id', value: orderId);
  }

  Future<String?> readLatestOrderId() =>
      _storage.read(key: 'tracking.latest_order_id');

  Future<String?> readTracking(String orderId) =>
      _storage.read(key: 'tracking.$orderId');

  Future<void> clearTracking(String orderId) async {
    await _storage.delete(key: 'tracking.$orderId');
    if (await readLatestOrderId() == orderId) {
      await _storage.delete(key: 'tracking.latest_order_id');
    }
  }

  Future<void> saveParticipant({
    required String sessionId,
    required String token,
  }) => _storage.write(key: 'participant.$sessionId', value: token);

  Future<String?> readParticipant(String sessionId) =>
      _storage.read(key: 'participant.$sessionId');

  Future<void> clearParticipant(String sessionId) =>
      _storage.delete(key: 'participant.$sessionId');

  Future<void> saveTableCustomerName(String tableToken, String name) => _storage
      .write(key: 'table.$tableToken.customer_name', value: name.trim());

  Future<String?> readTableCustomerName(String tableToken) =>
      _storage.read(key: 'table.$tableToken.customer_name');

  Future<void> saveTableParticipation({
    required String tableToken,
    required StoredTableParticipation participation,
  }) async {
    await saveLatestTableToken(tableToken);
    await _storage.write(
      key: 'table.$tableToken.session',
      value: participation.sessionId,
    );
    await _storage.write(
      key: 'table.$tableToken.person',
      value: participation.participantId,
    );
    await saveParticipant(
      sessionId: participation.sessionId,
      token: participation.token,
    );
    await _storage.write(
      key: 'participant.${participation.sessionId}.person',
      value: participation.participantId,
    );
    await _storage.write(
      key: 'participant.${participation.sessionId}.table',
      value: tableToken,
    );
  }

  Future<StoredTableParticipation?> readTableParticipation(
    String tableToken,
  ) async {
    final sessionId = await _storage.read(key: 'table.$tableToken.session');
    final participantId = await _storage.read(key: 'table.$tableToken.person');
    if (sessionId == null || participantId == null) return null;
    final token = await readParticipant(sessionId);
    if (token == null) return null;
    return StoredTableParticipation(
      sessionId: sessionId,
      participantId: participantId,
      token: token,
    );
  }

  Future<void> clearTableParticipation(String tableToken) async {
    final current = await readTableParticipation(tableToken);
    if (current != null) {
      await clearParticipant(current.sessionId);
      await _storage.delete(key: 'participant.${current.sessionId}.person');
      await _storage.delete(key: 'participant.${current.sessionId}.table');
    }
    await _storage.delete(key: 'table.$tableToken.session');
    await _storage.delete(key: 'table.$tableToken.person');
  }

  Future<(String, StoredTableParticipation)?> readSessionParticipation(
    String sessionId,
  ) async {
    final participantId = await _storage.read(
      key: 'participant.$sessionId.person',
    );
    final tableToken = await _storage.read(key: 'participant.$sessionId.table');
    final token = await readParticipant(sessionId);
    if (participantId == null || tableToken == null || token == null) {
      return null;
    }
    return (
      tableToken,
      StoredTableParticipation(
        sessionId: sessionId,
        participantId: participantId,
        token: token,
      ),
    );
  }
}
