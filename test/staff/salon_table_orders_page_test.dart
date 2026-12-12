import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/order_repository.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/staff/salon_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _OrderRepositoryMock extends Mock implements OrderRepository {}

void main() {
  testWidgets('shows each participant order and approves one independently', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(375, 812));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final repository = _OrderRepositoryMock();
    when(() => repository.updateStatus('ana', 'SENT_TO_KITCHEN'))
        .thenAnswer((_) async {});
    final orders = [
      _order('ana', 'Ana', 'Pão de Alho', 2200),
      _order('bruno', 'Bruno', 'Caipirinha de Limão', 1800),
      _order('carla', 'Carla', 'Batata Rústica', 4400),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [orderRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          home: SalonTableOrdersPage(tableLabel: 'Mesa 7', orders: orders),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byTooltip('Voltar'), findsOneWidget);
    expect(find.text('3 aguardando aprovação'), findsOneWidget);
    expect(find.text('Ana'), findsOneWidget);
    expect(find.text('Bruno'), findsOneWidget);
    expect(find.text('1× Pão de Alho'), findsOneWidget);
    expect(find.text('1× Caipirinha de Limão'), findsOneWidget);
    expect(find.text('Aprovar todos (3)'), findsOneWidget);
    expect(find.text('Recusar'), findsWidgets);
    expect(find.text('Aprovar'), findsWidgets);

    await tester.tap(find.text('Aprovar').first);
    await tester.pumpAndSettle();

    verify(() => repository.updateStatus('ana', 'SENT_TO_KITCHEN')).called(1);
    expect(find.text('2 aguardando aprovação'), findsOneWidget);
    expect(find.text('Aprovar todos (2)'), findsOneWidget);
    expect(find.text('Bruno'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Carla'), findsOneWidget);
    expect(find.text('1× Batata Rústica'), findsOneWidget);
  });
}

OrderView _order(String id, String name, String itemName, int cents) =>
    OrderView(
      id: id,
      status: 'PENDING_WAITRESS',
      customerName: name,
      createdAt: DateTime.utc(2026, 12, 12, 20, 5),
      tableOrderParticipant: OrderParticipantView(id: id, name: name),
      table: const TableReference(id: 'table-7', label: 'Mesa 7'),
      totalCents: cents,
      items: [
        OrderItemView(
          quantity: 1,
          productNameSnapshot: itemName,
          lineTotalCents: cents,
        ),
      ],
    );
