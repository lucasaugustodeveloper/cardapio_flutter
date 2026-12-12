import 'package:cardapio_flutter/main.dart';
import 'package:cardapio_flutter/core/app_config.dart';
import 'package:cardapio_flutter/customer/table_entry_page.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('opens administrative login from the initial screen', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'https://api.example.com',
      authOrigin: 'https://app.example.com',
    );
    await tester.pumpWidget(MyApp(config: config));
    await tester.pumpAndSettle();

    expect(find.text('Login administrativo'), findsOneWidget);
    await tester.tap(find.text('Login administrativo'));
    await tester.pumpAndSettle();

    expect(find.text('Entrar'), findsNWidgets(2));
    expect(find.text('E-mail'), findsOneWidget);
    expect(find.text('Senha'), findsOneWidget);
  });

  testWidgets('opens the table access screen in development', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'https://api.example.com',
      authOrigin: 'https://app.example.com',
    );
    await tester.pumpWidget(MyApp(config: config));
    await tester.pumpAndSettle();

    expect(find.text('ACESSO PELA MESA'), findsOneWidget);
    expect(find.text('Informe seus dados'), findsOneWidget);
    expect(find.text('Token da mesa *', findRichText: true), findsOneWidget);
    expect(find.text('Seu nome *', findRichText: true), findsOneWidget);
    expect(find.text('Ver cardápio'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Ver cardápio'),
          )
          .onPressed,
      isNull,
    );

    await tester.enterText(find.byType(TextField).at(0), 'ABC123');
    await tester.enterText(find.byType(TextField).at(1), 'Ana');
    await tester.pump();
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Ver cardápio'),
          )
          .onPressed,
      isNotNull,
    );
    await tester.tap(find.text('Ver cardápio'));
    await tester.pumpAndSettle();

    expect(find.byType(TableEntryPage), findsOneWidget);
    expect(
      tester.widget<TableEntryPage>(find.byType(TableEntryPage)).token,
      'ABC123',
    );
    expect(
      tester.widget<TableEntryPage>(find.byType(TableEntryPage)).customerName,
      'Ana',
    );
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.text('Flutter Demo Home Page'), findsNothing);
  });

  testWidgets('keeps the staff entry screen outside development', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    final config = AppConfig.parse(
      environment: 'staging',
      apiBaseUrl: 'https://api.example.com',
      authOrigin: 'https://app.example.com',
    );
    await tester.pumpWidget(MyApp(config: config));
    await tester.pumpAndSettle();

    expect(find.text('Cardápio Digital'), findsOneWidget);
    expect(find.text('Login administrativo'), findsOneWidget);
    expect(find.text('Informe seus dados'), findsNothing);
  });
}
