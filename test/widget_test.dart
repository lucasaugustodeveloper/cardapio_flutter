import 'package:cardapio_flutter/main.dart';
import 'package:cardapio_flutter/core/app_config.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('opens the Cardápio Digital app shell', (tester) async {
    FlutterSecureStorage.setMockInitialValues({});
    final config = AppConfig.parse(
      environment: 'development',
      apiBaseUrl: 'https://api.example.com',
      authOrigin: 'https://app.example.com',
    );
    await tester.pumpWidget(MyApp(config: config));
    await tester.pumpAndSettle();

    expect(find.text('Cardápio Digital'), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.text('Flutter Demo Home Page'), findsNothing);
  });
}
