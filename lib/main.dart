import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/app_config.dart';
import 'core/app_router.dart';
import 'core/providers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.config});

  final AppConfig? config;

  @override
  Widget build(BuildContext context) {
    try {
      final currentConfig = config ?? AppConfig.fromEnvironment();
      return ProviderScope(
        overrides: [configProvider.overrideWithValue(currentConfig)],
        child: const _AppRoot(),
      );
    } on ConfigurationException catch (error) {
      return MaterialApp(
        title: 'Cardápio Digital',
        home: Scaffold(
          appBar: AppBar(title: const Text('Cardápio Digital')),
          body: Center(child: Text(error.message)),
        ),
      );
    }
  }
}

class _AppRoot extends ConsumerStatefulWidget {
  const _AppRoot();

  @override
  ConsumerState<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends ConsumerState<_AppRoot> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(sessionProvider.notifier).restore());
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'Cardápio Digital',
    routerConfig: ref.watch(appRouterProvider),
  );
}
