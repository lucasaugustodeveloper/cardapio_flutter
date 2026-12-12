import 'package:cardapio_flutter/core/app_config.dart';
import 'package:cardapio_flutter/core/app_router.dart';
import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:cardapio_flutter/core/menu_repository.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/customer/table_entry_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MenuRepositoryMock extends Mock implements MenuRepository {}

void main() {
  testWidgets('reopens the saved table when the app starts', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    await CredentialStore(const FlutterSecureStorage())
        .saveLatestTableToken('qr-token');
    final menu = _MenuRepositoryMock();
    when(() => menu.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 7'));
    when(() => menu.categories()).thenAnswer((_) async => const []);
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'https://api.example.com',
      authOrigin: 'https://app.example.com',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          configProvider.overrideWithValue(config),
          menuRepositoryProvider.overrideWithValue(menu),
        ],
        child: Consumer(
          builder: (context, ref, _) =>
              MaterialApp.router(routerConfig: ref.watch(appRouterProvider)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(TableEntryPage), findsOneWidget);
    expect(
      tester.widget<TableEntryPage>(find.byType(TableEntryPage)).token,
      'qr-token',
    );
    expect(find.text('MESA 7'), findsOneWidget);
    verify(() => menu.resolveTable('qr-token')).called(1);
  });
}
