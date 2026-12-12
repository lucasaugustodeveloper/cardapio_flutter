import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/core/table_repository.dart';
import 'package:cardapio_flutter/customer/table_session_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _TableRepositoryMock extends Mock implements TableRepository {}

void main() {
  final session = TableSession(
    sessionId: 's1',
    revision: 3,
    completed: false,
    table: const TableReference(id: 't1', label: 'Mesa 4'),
    totalCents: 4250,
    participants: const [
      SessionParticipant(
        id: 'p1',
        name: 'Ana',
        items: [
          SessionItem(
            id: 'i1',
            productId: 'food',
            name: 'Prato',
            quantity: 1,
            unitPriceCents: 3000,
            lineTotalCents: 3000,
          ),
        ],
      ),
      SessionParticipant(
        id: 'p2',
        name: 'Bia',
        items: [
          SessionItem(
            id: 'i2',
            productId: 'juice',
            name: 'Suco',
            quantity: 1,
            unitPriceCents: 1250,
            lineTotalCents: 1250,
          ),
        ],
      ),
    ],
  );

  testWidgets('shows all participants and confirms the current revision', (
    tester,
  ) async {
    final repository = _TableRepositoryMock();
    when(() => repository.session('s1', 'secret'))
        .thenAnswer((_) async => session);
    when(() => repository.confirm('s1', 'secret', 3))
        .thenAnswer((_) async => const TableConfirmation(confirmed: true));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tableRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(
          home: TableSessionPage(
            sessionId: 's1',
            participantId: 'p1',
            participantToken: 'secret',
            tableToken: 'qr',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Meu pedido'), findsOneWidget);
    expect(find.text('Mesa 4 · Ana'), findsOneWidget);
    expect(find.text('Itens de Bia'), findsOneWidget);
    expect(find.text('Itens (2)'), findsOneWidget);
    expect(find.text('R\$ 42,50'), findsWidgets);
    await tester.tap(find.text('Enviar para a cozinha'));
    await tester.pumpAndSettle();
    verify(() => repository.confirm('s1', 'secret', 3)).called(1);
    expect(
      find.text('Aguardando as outras pessoas confirmarem.'),
      findsOneWidget,
    );
  });

  testWidgets('blocks confirming an empty shared order', (tester) async {
    final repository = _TableRepositoryMock();
    when(() => repository.session('s1', 'secret')).thenAnswer(
      (_) async => session.copyWith(participants: [], totalCents: 0),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tableRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(
          home: TableSessionPage(
            sessionId: 's1',
            participantId: 'p1',
            participantToken: 'secret',
            tableToken: 'qr',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Enviar para a cozinha'),
          )
          .onPressed,
      isNull,
    );
    verifyNever(() => repository.confirm(any(), any(), any()));
  });

  testWidgets('marks unavailable products after checkout conflict', (
    tester,
  ) async {
    final repository = _TableRepositoryMock();
    when(() => repository.session('s1', 'secret'))
        .thenAnswer((_) async => session);
    when(() => repository.confirm('s1', 'secret', 3)).thenThrow(
      DioException(
        requestOptions: RequestOptions(
          path: '/table-order-sessions/s1/confirm',
        ),
        response: Response(
          requestOptions: RequestOptions(
            path: '/table-order-sessions/s1/confirm',
          ),
          statusCode: 409,
          data: {
            'unavailableProductIds': ['food'],
          },
        ),
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tableRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(
          home: TableSessionPage(
            sessionId: 's1',
            participantId: 'p1',
            participantToken: 'secret',
            tableToken: 'qr',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enviar para a cozinha'));
    await tester.pumpAndSettle();

    expect(find.text('Indisponível · remova este item'), findsOneWidget);
    expect(find.text('Voltar ao cardápio'), findsOneWidget);
  });

  testWidgets('edits and removes an own item on a narrow screen', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final repository = _TableRepositoryMock();
    when(() => repository.session('s1', 'secret'))
        .thenAnswer((_) async => session);
    when(() => repository.setItem('s1', 'secret', 'food', 2))
        .thenAnswer((_) async => session);
    when(() => repository.removeItem('s1', 'secret', 'i1'))
        .thenAnswer((_) async => session);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tableRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(
          home: TableSessionPage(
            sessionId: 's1',
            participantId: 'p1',
            participantToken: 'secret',
            tableToken: 'qr',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byTooltip('Voltar')), const Size(44, 44));
    final price = tester.getTopLeft(find.text('R\$ 30,00'));
    final edit = tester.getTopLeft(find.byTooltip('Editar Prato'));
    final remove = tester.getTopLeft(find.byTooltip('Remover Prato'));
    expect(edit.dy, greaterThan(price.dy));
    expect(remove.dy, greaterThan(price.dy));
    expect(edit.dx, greaterThan(price.dx - 10));

    await tester.tap(find.byTooltip('Editar Prato'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Aumentar quantidade'));
    await tester.pump();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    verify(() => repository.setItem('s1', 'secret', 'food', 2)).called(1);

    await tester.tap(find.byTooltip('Remover Prato'));
    await tester.pumpAndSettle();
    verify(() => repository.removeItem('s1', 'secret', 'i1')).called(1);
    expect(tester.takeException(), isNull);
  });
}
