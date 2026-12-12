import 'package:dio/dio.dart';

import 'api_models.dart';

class OrderRepository {
  const OrderRepository(this._dio);

  final Dio _dio;

  Future<List<OrderView>> staffQueue() async {
    final response = await _dio.get<List<dynamic>>('/orders');
    return response.data!
        .map((value) => OrderView.fromJson(value as Map<String, dynamic>))
        .toList();
  }

  Future<OrderView> tracking(String orderId, String trackingToken) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/orders/${Uri.encodeComponent(orderId)}/tracking',
      options: Options(
        extra: {'public': true},
        headers: {'X-Order-Tracking-Token': trackingToken},
      ),
    );
    return OrderView.fromJson(response.data!);
  }

  Future<void> updateStatus(String orderId, String status) async {
    await _dio.patch<Map<String, dynamic>>(
      '/orders/${Uri.encodeComponent(orderId)}/status',
      data: {'status': status},
    );
  }
}
