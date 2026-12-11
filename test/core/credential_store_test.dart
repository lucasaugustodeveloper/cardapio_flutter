import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test('keeps admin, tracking and participant credentials separate', () async {
    final store = CredentialStore(const FlutterSecureStorage());

    await store.saveAdmin(accessToken: 'admin-token', role: 'WAITER');
    await store.saveTracking(orderId: 'order-1', token: 'tracking-token');
    await store.saveParticipant(
      sessionId: 'session-1',
      token: 'participant-token',
    );
    await store.clearAdmin();

    expect(await store.readAdmin(), isNull);
    expect(await store.readTracking('order-1'), 'tracking-token');
    expect(await store.readParticipant('session-1'), 'participant-token');
  });

  test('restores admin metadata without persisting a password', () async {
    final storage = const FlutterSecureStorage();
    final store = CredentialStore(storage);
    await store.saveAdmin(accessToken: 'admin-token', role: 'OWNER');

    final restored = await CredentialStore(storage).readAdmin();
    expect(restored?.accessToken, 'admin-token');
    expect(restored?.role, 'OWNER');
    expect((await storage.readAll()).keys, isNot(contains('password')));
  });
}
