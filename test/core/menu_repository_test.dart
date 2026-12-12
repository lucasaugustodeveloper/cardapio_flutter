import 'package:cardapio_flutter/core/menu_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void main() {
  test('loads categories with their nested public products', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    final adapter = DioAdapter(dio: dio);
    adapter.onGet(
      '/categories',
      (server) => server.reply(200, [
        {
          'id': 'drinks',
          'name': 'Bebidas',
          'products': [
            {
              'id': 'juice',
              'name': 'Suco natural',
              'description': 'Laranja espremida na hora',
              'price': 12.5,
              'available': true,
              'categoryId': 'drinks',
            },
          ],
        },
      ]),
    );
    final repository = MenuRepository(dio);

    final categories = await repository.categories();

    expect(categories, hasLength(1));
    expect(categories.single.name, 'Bebidas');
    expect(categories.single.products.single.name, 'Suco natural');
    expect(
      categories.single.products.single.description,
      'Laranja espremida na hora',
    );
    expect(categories.single.products.single.price, 12.5);
  });

  test(
    'resolves an encoded QR token through the public table endpoint',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final adapter = DioAdapter(dio: dio);
      adapter.onGet(
        '/tables/resolve/token%2Fwith%20space',
        (server) => server.reply(200, {'label': 'Mesa 12'}),
      );
      final repository = MenuRepository(dio);

      final table = await repository.resolveTable('token/with space');

      expect(table.label, 'Mesa 12');
    },
  );
}
