import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:cardapio_flutter/core/order_repository.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/customer/order_tracking_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _OrderRepositoryMock extends Mock implements OrderRepository {}

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  testWidgets('loads status and snapshot totals with a stored tracking token', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const storage = FlutterSecureStorage();
    await CredentialStore(storage).saveTracking(orderId: 'o1', token: 'secret');
    final orders = _OrderRepositoryMock();
    when(() => orders.tracking('o1', 'secret')).thenAnswer(
      (_) async => const OrderView(
        id: 'o1',
        status: 'PREPARING',
        table: TableReference(id: 't1', label: 'Mesa 7'),
        totalCents: 3250,
        items: [
          OrderItemView(
            name: 'Prato',
            quantity: 1,
            unitPriceCents: 3250,
            lineTotalCents: 3250,
          ),
        ],
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          orderRepositoryProvider.overrideWithValue(orders),
          secureStorageProvider.overrideWithValue(storage),
        ],
        child: const MaterialApp(home: OrderTrackingPage(orderId: 'o1')),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Acompanhar pedido'), findsOneWidget);
    expect(find.text('Mesa 7'), findsOneWidget);
    expect(find.text('Preparando'), findsWidgets);
    expect(find.text('1× Prato'), findsOneWidget);
    expect(find.text('ITENS DO PEDIDO'), findsOneWidget);
    expect(find.text('R\$ 32,50'), findsWidgets);
    expect(find.text('Voltar ao cardápio'), findsOneWidget);
    verify(() => orders.tracking('o1', 'secret')).called(1);
  });

  testWidgets('explains when the tracking credential is missing', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: OrderTrackingPage(orderId: 'unknown')),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Acesso ao pedido não encontrado neste aparelho.'),
      findsOneWidget,
    );
  });
}
