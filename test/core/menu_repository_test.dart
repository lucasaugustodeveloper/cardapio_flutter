import 'package:cardapio_flutter/core/menu_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void main() {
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
