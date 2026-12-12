import 'package:cardapio_flutter/admin/category_management_page.dart';
import 'package:cardapio_flutter/core/admin_menu_repository.dart';
import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _AdminMenuRepositoryMock extends Mock implements AdminMenuRepository {}

void main() {
  late _AdminMenuRepositoryMock repository;

  setUp(() {
    repository = _AdminMenuRepositoryMock();
  });

  Future<void> openPage(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [adminMenuRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: CategoryManagementPage()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('lists categories returned by the administrative API', (
    tester,
  ) async {
    when(() => repository.categories()).thenAnswer(
      (_) async => const [MenuCategory(id: 'drinks', name: 'Bebidas')],
    );

    await openPage(tester);

    expect(find.text('Bebidas'), findsOneWidget);
    verify(() => repository.categories()).called(1);
  });

  testWidgets('validates the required name and adds the API result', (
    tester,
  ) async {
    when(() => repository.categories()).thenAnswer((_) async => const []);
    when(() => repository.createCategory(name: 'Sobremesas')).thenAnswer(
      (_) async => const MenuCategory(id: 'desserts', name: 'Sobremesas'),
    );

    await openPage(tester);
    await tester.tap(find.text('Nova categoria'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Informe o nome da categoria.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Sobremesas');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Sobremesas'), findsOneWidget);
    verify(() => repository.createCategory(name: 'Sobremesas')).called(1);
  });

  testWidgets('edits a category and replaces it with the API result', (
    tester,
  ) async {
    when(() => repository.categories()).thenAnswer(
      (_) async => const [MenuCategory(id: 'drinks', name: 'Bebidas')],
    );
    when(() => repository.updateCategory(id: 'drinks', name: 'Bebidas geladas'))
        .thenAnswer(
          (_) async =>
              const MenuCategory(id: 'drinks', name: 'Bebidas geladas'),
        );

    await openPage(tester);
    await tester.tap(find.byTooltip('Editar Bebidas'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Bebidas geladas');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Bebidas geladas'), findsOneWidget);
    expect(find.text('Bebidas'), findsNothing);
  });

  testWidgets('shows validation errors returned by the API in the form', (
    tester,
  ) async {
    when(() => repository.categories()).thenAnswer((_) async => const []);
    when(() => repository.createCategory(name: 'Bebidas')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/categories'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/categories'),
          statusCode: 400,
          data: {
            'message': ['Nome inválido.'],
          },
        ),
      ),
    );

    await openPage(tester);
    await tester.tap(find.text('Nova categoria'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Bebidas');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Nome inválido.'), findsOneWidget);
    expect(find.text('Nova categoria'), findsNWidgets(2));
  });
}
