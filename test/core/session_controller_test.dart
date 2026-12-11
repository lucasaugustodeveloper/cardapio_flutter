import 'package:cardapio_flutter/core/auth_repository.dart';
import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test('restores staff session after restart through refresh', () async {
    final secure = const FlutterSecureStorage();
    await CredentialStore(secure)
        .saveAdmin(accessToken: 'old', role: 'MANAGER');
    final auth = MockAuthRepository();
    when(auth.refresh).thenAnswer(
      (_) async =>
          const StoredAdminSession(accessToken: 'new', role: 'MANAGER'),
    );
    final container = ProviderContainer(
      overrides: [
        secureStorageProvider.overrideWithValue(secure),
        authRepositoryProvider.overrideWithValue(auth),
      ],
    );
    addTearDown(container.dispose);

    await container.read(sessionProvider.notifier).restore();

    expect(container.read(sessionProvider).value?.accessToken, 'new');
    verify(auth.refresh).called(1);
  });
}
