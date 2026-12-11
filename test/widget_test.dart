import 'package:cardapio_flutter/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('opens the Cardápio Digital app shell', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Cardápio Digital'), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.text('Flutter Demo Home Page'), findsNothing);
  });
}
