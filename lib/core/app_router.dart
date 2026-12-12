import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'api_client.dart';
import '../customer/customer_entry_page.dart';
import '../customer/table_entry_page.dart';
import '../customer/table_session_page.dart';
import '../customer/order_tracking_page.dart';
import '../admin/category_management_page.dart';
import '../staff/salon_page.dart';
import 'app_config.dart';
import 'providers.dart';
import 'route_guard.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final isDevelopment =
      ref.watch(configProvider).environment == AppEnvironment.development;
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  final router = GoRouter(
    refreshListenable: refresh,
    redirect: (context, state) async {
      final sessionRedirect = redirectForSession(
        state.uri.path,
        ref.read(sessionProvider),
      );
      if (sessionRedirect != null) return sessionRedirect;
      if (state.uri.path != '/') return null;
      final token = await ref
          .read(credentialStoreProvider)
          .readLatestTableToken();
      return token == null ? null : '/mesa/${Uri.encodeComponent(token)}';
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) =>
            isDevelopment ? const CustomerEntryPage() : const _HomePage(),
      ),
      GoRoute(
        path: '/carregando',
        builder: (_, _) => const _PlaceholderPage(title: 'Carregando sessão'),
      ),
      GoRoute(path: '/login', builder: (_, _) => const LoginPage()),
      GoRoute(
        path: '/mesa/:token',
        builder: (_, state) => TableEntryPage(
          token: state.pathParameters['token']!,
          customerName: state.uri.queryParameters['nome'],
        ),
      ),
      GoRoute(path: '/cardapio', redirect: (_, _) => '/'),
      GoRoute(
        path: '/sessao/:id',
        builder: (_, state) => TableSessionLaunchPage(
          sessionId: state.pathParameters['id']!,
          routeData: state.extra is TableSessionRouteData
              ? state.extra! as TableSessionRouteData
              : null,
        ),
      ),
      GoRoute(
        path: '/acompanhar/:id',
        builder: (_, state) =>
            OrderTrackingPage(orderId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/admin',
        builder: (_, _) => const _StaffPage(title: 'Administração'),
      ),
      GoRoute(
        path: '/admin/cardapio/categorias',
        builder: (_, _) => const CategoryManagementPage(),
      ),
      GoRoute(
        path: '/salao',
        builder: (_, _) => const SalonPage()
      ),
      GoRoute(
        path: '/cozinha',
        builder: (_, _) => const _StaffPage(title: 'Cozinha'),
      ),
    ],
    errorBuilder: (_, _) =>
        const _PlaceholderPage(title: 'Página não encontrada'),
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Cardápio Digital')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton.icon(
              onPressed: () => context.go('/login'),
              icon: const Icon(Icons.admin_panel_settings_outlined),
              label: const Text('Login administrativo'),
            ),
          ),
        ),
      ),
    ),
  );
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: title == 'Administração'
        ? Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.restaurant_menu),
                      title: const Text('Categorias do cardápio'),
                      subtitle: const Text('Criar e editar categorias'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.go('/admin/cardapio/categorias'),
                    ),
                  ),
                ],
              ),
            ),
          )
        : const Center(child: Text('Esta área ainda não está disponível.')),
  );
}

class _StaffPage extends ConsumerWidget {
  const _StaffPage({required this.title});
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(
      title: Text(title),
      actions: [
        IconButton(
          tooltip: 'Sair',
          onPressed: () => ref.read(sessionProvider.notifier).logout(),
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    body: const Center(child: Text('Esta área ainda não está disponível.')),
  );
}

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);
    final error = session.hasError ? session.error : null;
    final message = error is DioException
        ? ApiFailure.fromDio(error).message
        : error == null
        ? null
        : 'Não foi possível entrar. Tente novamente.';
    return Scaffold(
      appBar: AppBar(title: const Text('Entrar')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    decoration: const InputDecoration(labelText: 'E-mail'),
                  ),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    autofillHints: const [AutofillHints.password],
                    decoration: const InputDecoration(labelText: 'Senha'),
                  ),
                  if (message != null) Text(message),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: session.isLoading
                        ? null
                        : () => ref
                              .read(sessionProvider.notifier)
                              .login(_email.text.trim(), _password.text),
                    child: const Text('Entrar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
