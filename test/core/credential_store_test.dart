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
    expect(await store.readLatestOrderId(), 'order-1');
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

  test(
    'keeps the customer name for the table after the session ends',
    () async {
      const storage = FlutterSecureStorage();
      final store = CredentialStore(storage);
      await store.saveTableCustomerName('qr-1', ' Ana ');
      await store.clearTableParticipation('qr-1');
      expect(
        await CredentialStore(storage).readTableCustomerName('qr-1'),
        'Ana',
      );
    },
  );

  test(
    'restores and clears table participation after an app restart',
    () async {
      const storage = FlutterSecureStorage();
      final store = CredentialStore(storage);
      await store.saveTableParticipation(
        tableToken: 'qr-1',
        participation: const StoredTableParticipation(
          sessionId: 's1',
          participantId: 'p1',
          token: 'secret',
        ),
      );

      final restored = await CredentialStore(storage)
          .readSessionParticipation('s1');
      expect(restored?.$1, 'qr-1');
      expect(restored?.$2.participantId, 'p1');
      expect(restored?.$2.token, 'secret');

      await store.clearTableParticipation('qr-1');
      expect(await store.readSessionParticipation('s1'), isNull);
    },
  );

  test(
    'restores the last table token and clears only the matching one',
    () async {
      const storage = FlutterSecureStorage();
      final store = CredentialStore(storage);
      await store.saveLatestTableToken('mesa-1');
      expect(await CredentialStore(storage).readLatestTableToken(), 'mesa-1');

      await store.clearLatestTableToken('mesa-2');
      expect(await store.readLatestTableToken(), 'mesa-1');

      await store.clearLatestTableToken('mesa-1');
      expect(await store.readLatestTableToken(), isNull);
    },
  );
}
