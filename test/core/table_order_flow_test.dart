import 'package:cardapio_flutter/core/order_repository.dart';
import 'package:cardapio_flutter/core/table_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void main() {
  final session = {
    'sessionId': 'session-1',
    'revision': 2,
    'completed': false,
    'table': {'id': 'table-1', 'label': 'Mesa 4'},
    'participants': <Object>[],
    'totalCents': 0,
    'participantId': 'person-1',
    'participantToken': 'secret-1',
  };

  test('joins with a trimmed name and writes the participant token only in headers', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    final adapter = DioAdapter(dio: dio);
    adapter.onPost(
      '/table-order-sessions',
      (server) => server.reply(201, session),
      data: {'tableToken': 'qr-1', 'name': 'Ana'},
    );
    adapter.onGet(
      '/table-order-sessions/session-1',
      (server) => server.reply(200, session),
      headers: {'X-Table-Participant-Token': 'secret-1'},
    );
    final repository = TableRepository(dio);

    final joined = await repository.join('qr-1', ' Ana ');
    final refreshed = await repository.session(joined.sessionId, 'secret-1');

    expect(joined.participantToken, 'secret-1');
    expect(refreshed.revision, 2);
  });

  test(
    'sets quantity, removes own item, leaves and confirms a revision',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final adapter = DioAdapter(dio: dio);
      const headers = {'X-Table-Participant-Token': 'secret-1'};
      adapter.onPost(
        '/table-order-sessions/session-1/items',
        (server) => server.reply(200, session),
        data: {'productId': 'product-1', 'quantity': 3},
        headers: headers,
      );
      adapter.onDelete(
        '/table-order-sessions/session-1/items/item-1',
        (server) => server.reply(200, session),
        headers: headers,
      );
      adapter.onPost(
        '/table-order-sessions/session-1/confirm',
        (server) => server.reply(200, {'confirmed': true, 'order': null}),
        data: {'revision': 2},
        headers: headers,
      );
      adapter.onPost(
        '/table-order-sessions/session-1/leave',
        (server) => server.reply(200, session),
        headers: headers,
      );
      final repository = TableRepository(dio);

      expect(
        (await repository.setItem(
          'session-1',
          'secret-1',
          'product-1',
          3,
        )).revision,
        2,
      );
      await repository.removeItem('session-1', 'secret-1', 'item-1');
      expect(
        (await repository.confirm('session-1', 'secret-1', 2)).confirmed,
        isTrue,
      );
      await repository.leave('session-1', 'secret-1');
    },
  );

  test(
    'tracks an order with its secret header and nullable historical totals',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final adapter = DioAdapter(dio: dio);
      adapter.onGet(
        '/orders/order-1/tracking',
        (server) => server.reply(200, {
          'id': 'order-1',
          'status': 'READY',
          'items': [
            {
              'name': null,
              'quantity': 1,
              'unitPriceCents': null,
              'lineTotalCents': null,
            },
          ],
          'subtotalCents': null,
          'totalCents': null,
        }),
        headers: {'X-Order-Tracking-Token': 'tracking-secret'},
      );

      final order = await OrderRepository(dio)
          .tracking('order-1', 'tracking-secret');

      expect(order.status, 'READY');
      expect(order.totalCents, isNull);
      expect(order.items.single.name, isNull);
    },
  );
}
