import 'package:dio/dio.dart';

import 'api_models.dart';

class TableRepository {
  const TableRepository(this._dio);

  final Dio _dio;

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
      options: Options(
        extra: {'public': true},
        headers: {'X-Table-Participant-Token': participantToken},
      ),
    );
    return TableSession.fromJson(response.data!);
  }
}
