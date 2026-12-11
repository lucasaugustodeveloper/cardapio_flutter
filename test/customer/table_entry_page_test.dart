import 'dart:async';

import 'package:cardapio_flutter/core/api_models.dart';
import 'package:cardapio_flutter/core/menu_repository.dart';
import 'package:cardapio_flutter/core/providers.dart';
import 'package:cardapio_flutter/customer/table_entry_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:material_ui/material_ui.dart';

class _MenuRepositoryMock extends Mock implements MenuRepository {}

void main() {
  late _MenuRepositoryMock repository;

  setUp(() {
    repository = _MenuRepositoryMock();
  });

  Future<void> pumpPage(WidgetTester tester, String token) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [menuRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(home: TableEntryPage(token: token)),
      ),
    );
  }

  testWidgets('resolves the QR token and displays the API table label', (
    tester,
  ) async {
    final response = Completer<ResolvedTable>();
    when(() => repository.resolveTable('qr-token'))
        .thenAnswer((_) => response.future);

    await pumpPage(tester, 'qr-token');
    expect(find.text('Carregando mesa...'), findsOneWidget);
    verify(() => repository.resolveTable('qr-token')).called(1);

    response.complete(const ResolvedTable(label: 'Mesa 12'));
    await tester.pumpAndSettle();

    expect(find.text('Mesa 12'), findsOneWidget);
  });

  testWidgets('offers retry after table resolution fails', (tester) async {
    var attempts = 0;
    when(() => repository.resolveTable('inactive-token')).thenAnswer((_) async {
      if (attempts++ == 0) {
        throw DioException(
          requestOptions: RequestOptions(
            path: '/tables/resolve/inactive-token',
          ),
          response: Response(
            requestOptions: RequestOptions(
              path: '/tables/resolve/inactive-token',
            ),
            statusCode: 404,
          ),
        );
      }
      return const ResolvedTable(label: 'Mesa 4');
    });

    await pumpPage(tester, 'inactive-token');
    await tester.pumpAndSettle();

    expect(
      find.text('Este link de mesa é inválido ou está inativo.'),
      findsOneWidget,
    );
    expect(find.text('Tentar novamente'), findsOneWidget);
    verify(() => repository.resolveTable('inactive-token')).called(1);

    await tester.tap(find.text('Tentar novamente'));
    await tester.pumpAndSettle();

    expect(find.text('Mesa 4'), findsOneWidget);
    verify(() => repository.resolveTable('inactive-token')).called(1);
  });

  testWidgets('shows a recoverable message when the network is unavailable', (
    tester,
  ) async {
    when(() => repository.resolveTable('qr-token')).thenAnswer((_) async {
      throw DioException(
        requestOptions: RequestOptions(path: '/tables/resolve/qr-token'),
        type: DioExceptionType.connectionError,
      );
    });

    await pumpPage(tester, 'qr-token');
    await tester.pumpAndSettle();

    expect(
      find.text('Não foi possível conectar. Verifique sua conexão.'),
      findsOneWidget,
    );
    expect(find.text('Tentar novamente'), findsOneWidget);
  });
}
