import 'package:dio/dio.dart';

import 'api_models.dart';

class TableConfirmation {
  const TableConfirmation({required this.confirmed, this.order});

  final bool confirmed;
  final OrderView? order;
}

class TableRepository {
  const TableRepository(this._dio);

  final Dio _dio;

  Options _participantOptions(String token) => Options(
    extra: {'public': true},
    headers: {'X-Table-Participant-Token': token},
  );

  Future<TableSession> join(String tableToken, String name) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/table-order-sessions',
      data: {'tableToken': tableToken, 'name': name.trim()},
      options: Options(extra: {'public': true}),
    );
    return TableSession.fromJson(response.data!);
  }

  Future<List<ManagedTable>> staffTables() async {
    final response = await _dio.get<List<dynamic>>('/tables');
    return response.data!
        .map((value) => ManagedTable.fromJson(value as Map<String, dynamic>))
        .toList();
  }

  Future<TableSession> session(
    String sessionId,
    String participantToken,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/table-order-sessions/${Uri.encodeComponent(sessionId)}',
      options: _participantOptions(participantToken),
    );
    return TableSession.fromJson(response.data!);
  }

  Future<TableSession> setItem(
    String sessionId,
    String participantToken,
    String productId,
    int quantity,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/table-order-sessions/${Uri.encodeComponent(sessionId)}/items',
      data: {'productId': productId, 'quantity': quantity},
      options: _participantOptions(participantToken),
    );
    return TableSession.fromJson(response.data!);
  }

  Future<TableSession> removeItem(
    String sessionId,
    String participantToken,
    String itemId,
  ) async {
    final response = await _dio.delete<Map<String, dynamic>>(
      '/table-order-sessions/${Uri.encodeComponent(sessionId)}/items/${Uri.encodeComponent(itemId)}',
      options: _participantOptions(participantToken),
    );
    return TableSession.fromJson(response.data!);
  }

  Future<TableSession> leave(String sessionId, String participantToken) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/table-order-sessions/${Uri.encodeComponent(sessionId)}/leave',
      options: _participantOptions(participantToken),
    );
    return TableSession.fromJson(response.data!);
  }

  Future<TableConfirmation> confirm(
    String sessionId,
    String participantToken,
    int revision,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/table-order-sessions/${Uri.encodeComponent(sessionId)}/confirm',
      data: {'revision': revision},
      options: _participantOptions(participantToken),
    );
    final data = response.data!;
    return TableConfirmation(
      confirmed: data['confirmed'] == true,
      order: data['order'] is Map<String, dynamic>
          ? OrderView.fromJson(data['order'] as Map<String, dynamic>)
          : null,
    );
  }
}
