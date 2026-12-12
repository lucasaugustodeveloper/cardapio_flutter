import 'package:cardapio_flutter/core/admin_menu_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void main() {
  late Dio dio;
  late DioAdapter adapter;
  late AdminMenuRepository repository;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    adapter = DioAdapter(dio: dio);
    dio.httpClientAdapter = adapter;
    repository = AdminMenuRepository(dio);
  });

  test('loads categories and parses the public read response', () async {
    adapter.onGet(
      '/categories',
      (server) => server.reply(200, [
        {'id': 'drinks', 'name': 'Bebidas', 'products': []},
      ]),
    );

    final categories = await repository.categories();

    expect(categories, hasLength(1));
    expect(categories.single.id, 'drinks');
    expect(categories.single.name, 'Bebidas');
  });

  test('creates a category with the supported name field', () async {
    adapter.onPost(
      '/categories',
      (server) => server.reply(201, {'id': 'desserts', 'name': 'Sobremesas'}),
      data: {'name': 'Sobremesas'},
    );

    final category = await repository.createCategory(name: 'Sobremesas');

    expect(category.id, 'desserts');
    expect(category.name, 'Sobremesas');
  });

  test('updates a category with PUT and returns the API version', () async {
    adapter.onPut(
      '/categories/drinks',
      (server) =>
          server.reply(200, {'id': 'drinks', 'name': 'Bebidas geladas'}),
      data: {'name': 'Bebidas geladas'},
    );

    final category = await repository.updateCategory(
      id: 'drinks',
      name: 'Bebidas geladas',
    );

    expect(category.id, 'drinks');
    expect(category.name, 'Bebidas geladas');
  });
}
