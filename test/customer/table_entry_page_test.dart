import 'dart:async';

import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/menu_repository.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/customer/table_entry_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:material_ui/material_ui.dart';

class _MenuRepositoryMock extends Mock implements MenuRepository {}

void main() {
  late _MenuRepositoryMock repository;

  setUp(() {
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

    expect(find.text('Mesa 12'), findsOneWidget);
    expect(find.text('Bebidas'), findsOneWidget);
    expect(find.text('Suco natural'), findsOneWidget);
    expect(find.text('Laranja espremida na hora'), findsOneWidget);
    expect(find.text('R\$ 12,50'), findsOneWidget);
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

  testWidgets('shows an empty menu when there are no available products', (
    tester,
  ) async {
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

    expect(find.text('Cardápio vazio'), findsOneWidget);
    expect(find.text('Ainda não há produtos disponíveis.'), findsOneWidget);
    expect(find.text('Produto indisponível'), findsNothing);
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

    await tester.tap(find.text('Tentar novamente'));
    await tester.pumpAndSettle();

    expect(find.text('Mesa 4'), findsOneWidget);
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
