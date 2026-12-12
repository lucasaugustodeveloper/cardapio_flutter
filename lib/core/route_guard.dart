import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'credential_store.dart';

String homeForRole(String role) => switch (role) {
  'OWNER' || 'MANAGER' => '/admin',
  'WAITER' => '/salao',
  'KITCHEN' => '/cozinha',
  _ => '/login',
};

String? redirectForSession(
  String location,
  AsyncValue<StoredAdminSession?> session,
) {
  final protected =
      location == '/admin' ||
      location.startsWith('/admin/') ||
      location == '/salao' ||
      location == '/cozinha';
  if (session.isLoading && protected) return '/carregando';
  final current = session.value;
  if (current == null) {
    return protected || location == '/carregando' ? '/login' : null;
  }
  if (location == '/login' || location == '/carregando') {
    return homeForRole(current.role);
  }
  final allowed = location == '/admin' || location.startsWith('/admin/')
      ? {'OWNER', 'MANAGER'}
      : switch (location) {
          '/salao' => {'OWNER', 'MANAGER', 'WAITER'},
          '/cozinha' => {'OWNER', 'MANAGER', 'KITCHEN'},
          _ => const <String>{},
        };
  return protected && !allowed.contains(current.role)
      ? homeForRole(current.role)
      : null;
}
