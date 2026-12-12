import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'api_client.dart';
import 'app_config.dart';
import 'admin_menu_repository.dart';
import 'auth_repository.dart';
import 'credential_store.dart';
import 'menu_repository.dart';
import 'order_repository.dart';
import 'secure_cookie_storage.dart';
import 'table_repository.dart';

final configProvider = Provider<AppConfig>(
  (ref) => throw StateError('Configuração não fornecida.'),
);
final secureStorageProvider = Provider<FlutterSecureStorage>(
  (ref) => const FlutterSecureStorage(),
);
final credentialStoreProvider = Provider<CredentialStore>(
  (ref) => CredentialStore(ref.watch(secureStorageProvider)),
);
final cookieJarProvider = Provider<PersistCookieJar>(
  (ref) => PersistCookieJar(
    storage: SecureCookieStorage(ref.watch(secureStorageProvider)),
  ),
);

final authDioProvider = Provider<Dio>((ref) {
  final config = ref.watch(configProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl.toString(),
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.add(CookieManager(ref.watch(cookieJarProvider)));
  ref.onDispose(() => dio.close());
  return dio;
});

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    dio: ref.watch(authDioProvider),
    config: ref.watch(configProvider),
    credentials: ref.watch(credentialStoreProvider),
    cookies: ref.watch(cookieJarProvider),
  ),
);

final sessionProvider =
    NotifierProvider<SessionController, AsyncValue<StoredAdminSession?>>(
      SessionController.new,
    );

class SessionController extends Notifier<AsyncValue<StoredAdminSession?>> {
  @override
  AsyncValue<StoredAdminSession?> build() => const AsyncLoading();

  Future<void> restore() async {
    try {
      final existing = await ref.read(credentialStoreProvider).readAdmin();
      if (existing == null) {
        state = const AsyncData(null);
        return;
      }
      state = AsyncData(await ref.read(authRepositoryProvider).refresh());
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    try {
      state = AsyncData(
        await ref.read(authRepositoryProvider).login(email, password),
      );
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }

  Future<void> logout() async {
    try {
      await ref.read(authRepositoryProvider).logout();
    } catch (_) {
      // A sessão local já foi removida pelo repositório.
    } finally {
      state = const AsyncData(null);
    }
  }

  void expire() => state = const AsyncData(null);
}

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(
    config: ref.watch(configProvider),
    auth: ref.watch(authRepositoryProvider),
    credentials: ref.watch(credentialStoreProvider),
    onSessionExpired: () => ref.read(sessionProvider.notifier).expire(),
  ),
);

final menuRepositoryProvider = Provider<MenuRepository>(
  (ref) => MenuRepository(ref.watch(apiClientProvider).dio),
);
final adminMenuRepositoryProvider = Provider<AdminMenuRepository>(
  (ref) => AdminMenuRepository(ref.watch(apiClientProvider).dio),
);
final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepository(ref.watch(apiClientProvider).dio),
);
final tableRepositoryProvider = Provider<TableRepository>(
  (ref) => TableRepository(ref.watch(apiClientProvider).dio),
);
