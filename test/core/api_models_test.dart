import 'package:cardapio_flutter/core/api_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses public menu prices and available products', () {
    final category = MenuCategory.fromJson({
      'id': 'category-1',
      'name': 'Lanches',
      'products': [
        {
          'id': 'product-1',
          'name': 'Sanduíche',
          'price': 16.3,
          'available': true,
        },
      ],
    });
    expect(category.products.single.price, 16.3);
    expect(category.toJson()['name'], 'Lanches');
  });

  test('parses table session with integer centavos', () {
    final session = TableSession.fromJson({
      'sessionId': 'session-1',
      'revision': 2,
      'completed': false,
      'table': {'id': 'table-1', 'label': 'Mesa 7'},
      'participants': [
        {
          'id': 'person-1',
          'name': 'Ana',
          'items': [
            {
              'id': 'item-1',
              'productId': 'product-1',
              'name': 'Sanduíche',
              'quantity': 1,
              'unitPriceCents': 1630,
              'lineTotalCents': 1630,
            },
          ],
        },
      ],
      'totalCents': 1630,
    });
    expect(session.participants.single.items.single.lineTotalCents, 1630);
  });

  test('allows null snapshots on historical orders', () {
    final order = OrderView.fromJson({
      'id': 'order-1',
      'status': 'READY',
      'subtotalCents': null,
      'totalCents': null,
      'items': [
        {
          'id': 'item-1',
          'quantity': 1,
          'productNameSnapshot': null,
          'unitPriceCents': null,
          'lineTotalCents': null,
        },
      ],
    });
    expect(order.items.single.unitPriceCents, isNull);
  });
}
