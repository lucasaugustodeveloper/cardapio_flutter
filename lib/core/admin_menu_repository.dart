import 'package:dio/dio.dart';

import 'api_models.dart';

class AdminMenuRepository {
  const AdminMenuRepository(this._dio);

  final Dio _dio;

  Future<List<MenuCategory>> categories() async {
    final response = await _dio.get<List<dynamic>>('/categories');
    return response.data!
        .map((value) => MenuCategory.fromJson(value as Map<String, dynamic>))
        .toList();
  }

  Future<MenuCategory> createCategory({required String name}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/categories',
      data: {'name': name},
    );
    return MenuCategory.fromJson(response.data!);
  }

  Future<MenuCategory> updateCategory({
    required String id,
    required String name,
  }) async {
    final response = await _dio.put<Map<String, dynamic>>(
      '/categories/${Uri.encodeComponent(id)}',
      data: {'name': name},
    );
    return MenuCategory.fromJson(response.data!);
  }
}
