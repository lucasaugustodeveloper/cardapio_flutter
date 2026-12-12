import 'package:cardapio_flutter/core/credential_store.dart';
import 'package:cardapio_flutter/core/route_guard.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('requires login for staff routes', () {
    expect(redirectForSession('/admin', const AsyncData(null)), '/login');
    expect(
      redirectForSession('/admin/cardapio/categorias', const AsyncData(null)),
      '/login',
    );
    expect(redirectForSession('/mesa/qr-token', const AsyncData(null)), isNull);
  });

  test('sends authenticated staff to their allowed area', () {
    const kitchen = AsyncData(
      StoredAdminSession(accessToken: 'token', role: 'KITCHEN'),
    );
    expect(redirectForSession('/login', kitchen), '/cozinha');
    expect(redirectForSession('/admin', kitchen), '/cozinha');
    expect(
      redirectForSession('/admin/cardapio/categorias', kitchen),
      '/cozinha',
    );
    expect(redirectForSession('/cozinha', kitchen), isNull);
  });

  test('allows owners and managers to open nested administration routes', () {
    const owner = AsyncData(
      StoredAdminSession(accessToken: 'token', role: 'OWNER'),
    );
    expect(redirectForSession('/admin/cardapio/categorias', owner), isNull);
  });

  test('holds protected navigation while restoring the session', () {
    expect(redirectForSession('/admin', const AsyncLoading()), '/carregando');
  });
}
