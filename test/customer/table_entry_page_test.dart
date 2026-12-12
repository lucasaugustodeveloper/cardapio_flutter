import 'dart:async';

import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/menu_repository.dart';
import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:cardapio_flutter/core/table_repository.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/customer/table_entry_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:material_ui/material_ui.dart';

class _MenuRepositoryMock extends Mock implements MenuRepository {}

class _TableRepositoryMock extends Mock implements TableRepository {}

void main() {
  late _MenuRepositoryMock repository;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    repository = _MenuRepositoryMock();
  });

  Future<void> pumpPage(WidgetTester tester, String token) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(home: TableEntryPage(token: token)),
      ),
    );
  }

  testWidgets('loads and displays the menu after resolving a QR token', (
    tester,
  ) async {
    final response = Completer<ResolvedTable>();
    final categories = Completer<List<MenuCategory>>();
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) => response.future);
    when(() => repository.categories()).thenAnswer((_) => categories.future);

    await pumpPage(tester, 'qr-token');
    expect(find.text('Carregando mesa...'), findsOneWidget);
    verify(() => repository.resolveTable('qr-token')).called(1);
    verifyNever(() => repository.categories());

    response.complete(const ResolvedTable(label: 'Mesa 12'));
    await tester.pump();
    expect(find.text('Carregando cardápio...'), findsOneWidget);
    verify(() => repository.categories()).called(1);

    categories.complete([
      const MenuCategory(
        id: 'drinks',
        name: 'Bebidas',
        products: [
          MenuProduct(
            id: 'juice',
            name: 'Suco natural',
            description: 'Laranja espremida na hora',
            price: 12.5,
          ),
        ],
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.text('MESA 12'), findsOneWidget);
    expect(find.text('Bebidas'), findsOneWidget);
    expect(find.text('Suco natural'), findsOneWidget);
    expect(find.text('Laranja espremida na hora'), findsOneWidget);
    expect(find.text('R\$ 12,50'), findsOneWidget);
    expect(
      await CredentialStore(const FlutterSecureStorage())
          .readLatestTableToken(),
      'qr-token',
    );
  });

  testWidgets('shows the saved customer initial when reopening the table', (
    tester,
  ) async {
    final store = CredentialStore(const FlutterSecureStorage());
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 7'));
    when(() => repository.categories()).thenAnswer((_) async => const []);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(
          home: TableEntryPage(token: 'qr-token', customerName: 'Ana'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(await store.readTableCustomerName('qr-token'), 'Ana');

    await tester.pumpWidget(const SizedBox.shrink());
    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();

    expect(find.text('Olá, Ana'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('filters visible products when a category is selected', (
    tester,
  ) async {
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 12'));
    when(() => repository.categories()).thenAnswer(
      (_) async => const [
        MenuCategory(
          id: 'drinks',
          name: 'Bebidas',
          products: [
            MenuProduct(id: 'juice', name: 'Suco natural', price: 12.5),
          ],
        ),
        MenuCategory(
          id: 'sandwiches',
          name: 'Lanches',
          products: [MenuProduct(id: 'toast', name: 'Tostado', price: 18)],
        ),
      ],
    );

    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();
    expect(find.text('Suco natural'), findsOneWidget);
    expect(find.text('Tostado'), findsOneWidget);

    await tester.tap(find.text('Bebidas'));
    await tester.pumpAndSettle();

    expect(find.text('Suco natural'), findsOneWidget);
    expect(find.text('Tostado'), findsNothing);
  });

  testWidgets('searches products and shows contract-backed detail', (
    tester,
  ) async {
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 7'));
    when(() => repository.categories()).thenAnswer(
      (_) async => const [
        MenuCategory(
          id: 'food',
          name: 'Pratos',
          products: [
            MenuProduct(id: 'bowl', name: 'Bowl Vegano', price: 32),
            MenuProduct(
              id: 'risotto',
              name: 'Risoto',
              price: 58,
              available: false,
            ),
          ],
        ),
      ],
    );

    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'bowl');
    await tester.pump();
    expect(find.text('Bowl Vegano'), findsOneWidget);
    expect(find.text('Risoto'), findsNothing);

    await tester.tap(find.text('Bowl Vegano'));
    await tester.pumpAndSettle();
    expect(find.text('R\$ 32,00'), findsWidgets);
    expect(find.text('Adicionar'), findsOneWidget);
  });

  testWidgets('joins the shared session before adding the first item', (
    tester,
  ) async {
    final tables = _TableRepositoryMock();
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 7'));
    when(() => repository.categories()).thenAnswer(
      (_) async => const [
        MenuCategory(
          id: 'food',
          name: 'Pratos',
          products: [MenuProduct(id: 'bowl', name: 'Bowl Vegano', price: 32)],
        ),
      ],
    );
    const joined = TableSession(
      sessionId: 's1',
      revision: 1,
      completed: false,
      table: TableReference(id: 't1', label: 'Mesa 7'),
      participantId: 'p1',
      participantToken: 'secret',
      totalCents: 0,
    );
    when(() => tables.join('qr-token', 'Ana')).thenAnswer((_) async => joined);
    when(() => tables.setItem('s1', 'secret', 'bowl', 1)).thenAnswer(
      (_) async => joined.copyWith(
        revision: 2,
        totalCents: 3200,
        participants: const [
          SessionParticipant(
            id: 'p1',
            name: 'Ana',
            items: [
              SessionItem(
                id: 'i1',
                productId: 'bowl',
                name: 'Bowl Vegano',
                quantity: 1,
                unitPriceCents: 3200,
                lineTotalCents: 3200,
              ),
            ],
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          menuRepositoryProvider.overrideWithValue(repository),
          tableRepositoryProvider.overrideWithValue(tables),
        ],
        child: const MaterialApp(
          home: TableEntryPage(token: 'qr-token', customerName: 'Ana'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Adicionar Bowl Vegano'));
    await tester.pumpAndSettle();

    verifyInOrder([
      () => tables.join('qr-token', 'Ana'),
      () => tables.setItem('s1', 'secret', 'bowl', 1),
    ]);
    expect(find.text('1 item'), findsOneWidget);
    expect(find.byTooltip('Diminuir Bowl Vegano'), findsOneWidget);
  });

  testWidgets('resumes a saved participation before changing its item', (
    tester,
  ) async {
    await CredentialStore(const FlutterSecureStorage()).saveTableParticipation(
      tableToken: 'qr-token',
      participation: const StoredTableParticipation(
        sessionId: 's1',
        participantId: 'p1',
        token: 'secret',
      ),
    );
    final tables = _TableRepositoryMock();
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 7'));
    when(() => repository.categories()).thenAnswer(
      (_) async => const [
        MenuCategory(
          id: 'food',
          name: 'Pratos',
          products: [MenuProduct(id: 'bowl', name: 'Bowl Vegano', price: 32)],
        ),
      ],
    );
    const saved = TableSession(
      sessionId: 's1',
      revision: 2,
      completed: false,
      table: TableReference(id: 't1', label: 'Mesa 7'),
      totalCents: 3200,
      participants: [
        SessionParticipant(
          id: 'p1',
          name: 'Ana',
          items: [
            SessionItem(
              id: 'i1',
              productId: 'bowl',
              name: 'Bowl Vegano',
              quantity: 1,
              unitPriceCents: 3200,
              lineTotalCents: 3200,
            ),
          ],
        ),
      ],
    );
    var attempts = 0;
    when(() => tables.session('s1', 'secret')).thenAnswer((_) async {
      if (attempts++ == 0) {
        throw DioException(
          requestOptions: RequestOptions(path: '/table-order-sessions/s1'),
          type: DioExceptionType.connectionError,
        );
      }
      return saved;
    });
    when(() => tables.setItem('s1', 'secret', 'bowl', 2))
        .thenAnswer((_) async => saved.copyWith(revision: 3, totalCents: 6400));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          menuRepositoryProvider.overrideWithValue(repository),
          tableRepositoryProvider.overrideWithValue(tables),
        ],
        child: const MaterialApp(home: TableEntryPage(token: 'qr-token')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Adicionar Bowl Vegano'));
    await tester.pumpAndSettle();

    verify(() => tables.setItem('s1', 'secret', 'bowl', 2)).called(1);
    verifyNever(() => tables.join(any(), any()));
  });

  testWidgets('decreases quantity and removes the last item on the menu', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await CredentialStore(const FlutterSecureStorage()).saveTableParticipation(
      tableToken: 'qr-token',
      participation: const StoredTableParticipation(
        sessionId: 's1',
        participantId: 'p1',
        token: 'secret',
      ),
    );
    final tables = _TableRepositoryMock();
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 7'));
    when(() => repository.categories()).thenAnswer(
      (_) async => const [
        MenuCategory(
          id: 'food',
          name: 'Pratos',
          products: [MenuProduct(id: 'bowl', name: 'Bowl Vegano', price: 32)],
        ),
      ],
    );
    TableSession withQuantity(int quantity) => TableSession(
      sessionId: 's1',
      revision: 2,
      completed: false,
      table: const TableReference(id: 't1', label: 'Mesa 7'),
      totalCents: quantity * 3200,
      participants: [
        SessionParticipant(
          id: 'p1',
          name: 'Ana',
          items: [
            if (quantity > 0)
              SessionItem(
                id: 'i1',
                productId: 'bowl',
                name: 'Bowl Vegano',
                quantity: quantity,
                unitPriceCents: 3200,
                lineTotalCents: quantity * 3200,
              ),
          ],
        ),
      ],
    );
    when(() => tables.session('s1', 'secret'))
        .thenAnswer((_) async => withQuantity(2));
    when(() => tables.setItem('s1', 'secret', 'bowl', 1))
        .thenAnswer((_) async => withQuantity(1));
    when(() => tables.removeItem('s1', 'secret', 'i1'))
        .thenAnswer((_) async => withQuantity(0));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          menuRepositoryProvider.overrideWithValue(repository),
          tableRepositoryProvider.overrideWithValue(tables),
        ],
        child: const MaterialApp(home: TableEntryPage(token: 'qr-token')),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byTooltip('Diminuir Bowl Vegano'), findsOneWidget);
    expect(find.text('2 itens'), findsOneWidget);
    expect(find.text('R\$ 64,00'), findsOneWidget);
    final footerLine = tester.getCenter(find.text('Meu pedido')).dy;
    expect(tester.getCenter(find.text('2 itens')).dy, closeTo(footerLine, 1));
    expect(tester.getCenter(find.text('R\$ 64,00')).dy, closeTo(footerLine, 1));

    await tester.tap(find.byTooltip('Diminuir Bowl Vegano'));
    await tester.pumpAndSettle();
    verify(() => tables.setItem('s1', 'secret', 'bowl', 1)).called(1);
    expect(find.text('1 item'), findsOneWidget);

    await tester.tap(find.byTooltip('Diminuir Bowl Vegano'));
    await tester.pumpAndSettle();
    verify(() => tables.removeItem('s1', 'secret', 'i1')).called(1);
    expect(find.byTooltip('Diminuir Bowl Vegano'), findsNothing);
    expect(find.text('Meu pedido'), findsNothing);
  });

  testWidgets('shows unavailable products as sold out', (tester) async {
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 12'));
    when(() => repository.categories()).thenAnswer(
      (_) async => const [
        MenuCategory(
          id: 'food',
          name: 'Comidas',
          products: [
            MenuProduct(
              id: 'unavailable',
              name: 'Produto indisponível',
              price: 10,
              available: false,
            ),
          ],
        ),
      ],
    );

    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();

    expect(find.text('Produto indisponível'), findsOneWidget);
    expect(find.text('⊘ ESGOTADO'), findsOneWidget);
    expect(
      tester.widget<IconButton>(find.byType(IconButton).last).onPressed,
      isNull,
    );
  });

  testWidgets('offers retry when loading the public menu fails', (
    tester,
  ) async {
    var attempts = 0;
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) async => const ResolvedTable(label: 'Mesa 12'));
    when(() => repository.categories()).thenAnswer((_) async {
      if (attempts++ == 0) {
        throw DioException(
          requestOptions: RequestOptions(path: '/categories'),
          type: DioExceptionType.connectionError,
        );
      }
      return const [
        MenuCategory(
          id: 'drinks',
          name: 'Bebidas',
          products: [
            MenuProduct(id: 'juice', name: 'Suco natural', price: 12.5),
          ],
        ),
      ];
    });

    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();

    expect(
      find.text('Não foi possível conectar. Verifique sua conexão.'),
      findsOneWidget,
    );
    expect(find.text('Tentar novamente'), findsOneWidget);
    verify(() => repository.resolveTable('qr-token')).called(1);

    await tester.tap(find.text('Tentar novamente'));
    await tester.pumpAndSettle();

    expect(find.text('Suco natural'), findsOneWidget);
    verifyNever(() => repository.resolveTable('qr-token'));
    verify(() => repository.categories()).called(2);
  });

  testWidgets('offers retry after table resolution fails', (tester) async {
    final store = CredentialStore(const FlutterSecureStorage());
    await store.saveLatestTableToken('inactive-token');
    var attempts = 0;
    when(() => repository.resolveTable('inactive-token')).thenAnswer((_) async {
      if (attempts++ == 0) {
        throw DioException(
          requestOptions: RequestOptions(
            path: '/tables/resolve/inactive-token',
          ),
          response: Response(
            requestOptions: RequestOptions(
              path: '/tables/resolve/inactive-token',
            ),
            statusCode: 404,
          ),
        );
      }
      return const ResolvedTable(label: 'Mesa 4');
    });
    when(() => repository.categories()).thenAnswer((_) async => const []);

    await pumpPage(tester, 'inactive-token');
    await tester.pumpAndSettle();

    expect(
      find.text('Este link de mesa é inválido ou está inativo.'),
      findsOneWidget,
    );
    expect(find.text('Tentar novamente'), findsOneWidget);
    verify(() => repository.resolveTable('inactive-token')).called(1);
    expect(await store.readLatestTableToken(), isNull);

    await tester.tap(find.text('Tentar novamente'));
    await tester.pumpAndSettle();

    expect(find.text('MESA 4'), findsOneWidget);
    verify(() => repository.resolveTable('inactive-token')).called(1);
  });

  testWidgets('shows a recoverable message when the network is unavailable', (
    tester,
  ) async {
    when(() => repository.resolveTable('qr-token')).thenAnswer((_) async {
      throw DioException(
        requestOptions: RequestOptions(path: '/tables/resolve/qr-token'),
        type: DioExceptionType.connectionError,
      );
    });

    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();

    expect(
      find.text('Não foi possível conectar. Verifique sua conexão.'),
      findsOneWidget,
    );
    expect(find.text('Tentar novamente'), findsOneWidget);
  });
}
