import 'package:dio/dio.dart';

import 'api_models.dart';

class MenuRepository {
  const MenuRepository(this._dio);

  final Dio _dio;

  Future<List<MenuCategory>> categories() async {
    final response = await _dio.get<List<dynamic>>(
      '/categories',
      options: Options(extra: {'public': true}),
    );
    return response.data!
        .map((value) => MenuCategory.fromJson(value as Map<String, dynamic>))
        .toList();
  }

  Future<ProductPage> products({int page = 1}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/products',
      queryParameters: {'page': page},
      options: Options(extra: {'public': true}),
    );
    return ProductPage.fromJson(response.data!);
  }

  Future<ResolvedTable> resolveTable(String token) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/tables/resolve/${Uri.encodeComponent(token)}',
      options: Options(extra: {'public': true}),
    );
    return ResolvedTable.fromJson(response.data!);
  }
}
