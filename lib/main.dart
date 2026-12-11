import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cardápio Digital',
      home: Scaffold(
        appBar: AppBar(title: Text('Cardápio Digital')),
        body: const SizedBox.expand(),
      ),
    );
  }
}
