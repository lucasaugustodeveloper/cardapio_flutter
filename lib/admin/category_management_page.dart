import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api_client.dart';
import '../core/api_models.dart';
import '../core/providers.dart';

class CategoryManagementPage extends ConsumerStatefulWidget {
  const CategoryManagementPage({super.key});

  @override
  ConsumerState<CategoryManagementPage> createState() =>
      _CategoryManagementPageState();
}

class _CategoryManagementPageState
    extends ConsumerState<CategoryManagementPage> {
  late Future<List<MenuCategory>> _categories;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _categories = _loadCategories();
  }

  Future<List<MenuCategory>> _loadCategories() async {
    try {
      final result = await ref.read(adminMenuRepositoryProvider).categories();
      if (mounted) {
        setState(() => _loadError = null);
      }
      return result;
    } on DioException catch (error) {
      if (mounted) {
        setState(() => _loadError = _errorMessage(error));
      }
      rethrow;
    } catch (_) {
      if (mounted) {
        setState(() => _loadError = 'Não foi possível carregar as categorias.');
      }
      rethrow;
    }
  }

  void _reload() {
    setState(() {
      _loadError = null;
      _categories = _loadCategories();
    });
  }

  Future<void> _openForm({MenuCategory? category}) async {
    final saved = await showDialog<MenuCategory>(
      context: context,
      builder: (_) => _CategoryFormDialog(category: category),
    );
    if (saved == null || !mounted) return;

    setState(() {
      _categories = _categories.then((items) {
        final index = items.indexWhere((item) => item.id == saved.id);
        if (index == -1) return [...items, saved];
        final updated = [...items];
        updated[index] = saved;
        return updated;
      }, onError: (Object _) => <MenuCategory>[saved]);
      _loadError = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          category == null ? 'Categoria criada.' : 'Categoria atualizada.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Voltar à administração',
        onPressed: () => context.go('/admin'),
        icon: const Icon(Icons.arrow_back),
      ),
      title: const Text('Categorias'),
      actions: [
        IconButton(
          tooltip: 'Sair',
          onPressed: () => ref.read(sessionProvider.notifier).logout(),
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => _openForm(),
      icon: const Icon(Icons.add),
      label: const Text('Nova categoria'),
    ),
    body: FutureBuilder<List<MenuCategory>>(
      future: _categories,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return _PageMessage(
            message: _loadError ?? 'Não foi possível carregar as categorias.',
            actionLabel: 'Tentar novamente',
            onAction: _reload,
          );
        }
        final categories = snapshot.data ?? const <MenuCategory>[];
        if (categories.isEmpty) {
          return _PageMessage(
            message: 'Nenhuma categoria cadastrada.',
            actionLabel: 'Criar categoria',
            onAction: () => _openForm(),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: categories.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final category = categories[index];
            return Card(
              child: ListTile(
                title: Text(category.name),
                trailing: IconButton(
                  tooltip: 'Editar ${category.name}',
                  onPressed: () => _openForm(category: category),
                  icon: const Icon(Icons.edit_outlined),
                ),
              ),
            );
          },
        );
      },
    ),
  );
}

class _CategoryFormDialog extends ConsumerStatefulWidget {
  const _CategoryFormDialog({this.category});

  final MenuCategory? category;

  @override
  ConsumerState<_CategoryFormDialog> createState() =>
      _CategoryFormDialogState();
}

class _CategoryFormDialogState extends ConsumerState<_CategoryFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  bool _saving = false;
  String? _serverError;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.category?.name ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _serverError = null;
    });
    final repository = ref.read(adminMenuRepositoryProvider);
    try {
      final category = widget.category;
      final saved = category == null
          ? await repository.createCategory(name: _name.text.trim())
          : await repository.updateCategory(
              id: category.id,
              name: _name.text.trim(),
            );
      if (mounted) Navigator.of(context).pop(saved);
    } on DioException catch (error) {
      if (mounted) setState(() => _serverError = _errorMessage(error));
    } catch (_) {
      if (mounted) {
        setState(() => _serverError = 'Não foi possível salvar a categoria.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.category == null ? 'Nova categoria' : 'Editar categoria',
    ),
    content: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _name,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Nome'),
                validator: (value) => value?.trim().isNotEmpty == true
                    ? null
                    : 'Informe o nome da categoria.',
              ),
              if (_serverError != null) ...[
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _serverError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => Navigator.of(context).pop(),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        onPressed: _saving ? null : _save,
        child: _saving
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Salvar'),
      ),
    ],
  );
}

class _PageMessage extends StatelessWidget {
  const _PageMessage({
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          TextButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    ),
  );
}

String _errorMessage(DioException error) {
  final data = error.response?.data;
  final message = data is Map<String, dynamic> ? data['message'] : null;
  if (message is String && message.trim().isNotEmpty) return message;
  if (message is List && message.isNotEmpty) return message.join('\n');
  return ApiFailure.fromDio(error).message;
}
