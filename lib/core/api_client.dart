import 'dart:async';

import 'package:dio/dio.dart';

import 'app_config.dart';
import 'auth_repository.dart';
import 'credential_store.dart';

class ApiFailure implements Exception {
  const ApiFailure(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  factory ApiFailure.fromDio(DioException error) {
    final status = error.response?.statusCode;
    final message = switch (status) {
      400 => 'Dados inválidos. Confira as informações e tente novamente.',
      401 => 'Sua sessão expirou. Entre novamente.',
      403 => 'Você não tem permissão para esta ação.',
      404 => 'Informação não encontrada.',
      409 => 'Os dados mudaram. Atualize e tente novamente.',
      int code when code >= 500 =>
        'O servidor está indisponível. Tente novamente.',
      _ => 'Não foi possível conectar. Verifique sua conexão.',
    };
    return ApiFailure(message, statusCode: status);
  }

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({
    required AppConfig config,
    required AuthRepository auth,
    required CredentialStore credentials,
    required this.onSessionExpired,
    Dio? dio,
  }) : dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: config.apiBaseUrl.toString(),
               connectTimeout: const Duration(seconds: 10),
               receiveTimeout: const Duration(seconds: 20),
               sendTimeout: const Duration(seconds: 20),
               headers: {'Accept': 'application/json'},
             ),
           ) {
    this.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (options.extra['public'] != true) {
            final session = await credentials.readAdmin();
            if (session != null) {
              options.headers['Authorization'] =
                  'Bearer ${session.accessToken}';
            }
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final request = error.requestOptions;
          if (error.response?.statusCode == 401 &&
              request.extra['refreshed'] == true) {
            await auth.clearSession();
            onSessionExpired();
            handler.next(error);
            return;
          }
          if (error.response?.statusCode != 401 ||
              request.extra['public'] == true ||
              request.extra['refreshed'] == true) {
            handler.next(error);
            return;
          }
          late final StoredAdminSession next;
          try {
            next = await (_refreshing ??= auth.refresh());
          } catch (_) {
            await auth.clearSession();
            onSessionExpired();
            handler.next(error);
            return;
          } finally {
            _refreshing = null;
          }
          final retry = request.copyWith(
            headers: {
              ...request.headers,
              'Authorization': 'Bearer ${next.accessToken}',
            },
            extra: {...request.extra, 'refreshed': true},
          );
          try {
            handler.resolve(await this.dio.fetch<dynamic>(retry));
          } on DioException catch (retryError) {
            handler.next(retryError);
          }
        },
      ),
    );
  }

  final Dio dio;
  final void Function() onSessionExpired;
  Future<StoredAdminSession>? _refreshing;
}
