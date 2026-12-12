import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api_client.dart';
import '../core/api_models.dart';
import '../core/providers.dart';

class TableEntryPage extends ConsumerStatefulWidget {
  const TableEntryPage({required this.token, super.key});

  final String token;

  @override
  ConsumerState<TableEntryPage> createState() => _TableEntryPageState();
}

class _TableEntryPageState extends ConsumerState<TableEntryPage> {
  late Future<ResolvedTable> _table;
  Future<List<MenuCategory>>? _categories;
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    _table = _resolveTableAndLoadCategories();
  }

  Future<ResolvedTable> _resolveTableAndLoadCategories() async {
    final table = await ref
        .read(menuRepositoryProvider)
        .resolveTable(widget.token);
    if (mounted) {
      setState(() {
        _categories = _fetchCategories();
      });
    }
    return table;
  }

  void _retryTable() {
    setState(() {
      _selectedCategoryId = null;
      _categories = null;
      _table = _resolveTableAndLoadCategories();
    });
  }

  void _retryCategories() {
    setState(() {
      _selectedCategoryId = null;
      _categories = _fetchCategories();
    });
  }

  Future<List<MenuCategory>> _fetchCategories() {
    final future = ref.read(menuRepositoryProvider).categories();
    unawaited(future.then<void>((_) {}, onError: (Object _) {}));
    return future;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Cardápio')),
    body: SafeArea(
      child: FutureBuilder<ResolvedTable>(
        future: _table,
        builder: (context, tableSnapshot) {
          if (tableSnapshot.hasError) {
            return _error(tableSnapshot.error, onRetry: _retryTable);
          }
          if (!tableSnapshot.hasData) {
            return const _LoadingMessage(message: 'Carregando mesa...');
          }
          final categories = _categories;
          if (categories == null) {
            return const _LoadingMessage(message: 'Carregando cardápio...');
          }
          return FutureBuilder<List<MenuCategory>>(
            future: categories,
            builder: (context, menuSnapshot) {
              if (menuSnapshot.hasError) {
                return _error(menuSnapshot.error, onRetry: _retryCategories);
              }
              if (!menuSnapshot.hasData) {
                return const _LoadingMessage(message: 'Carregando cardápio...');
              }
              return _buildMenu(
                context,
                tableSnapshot.data!,
                menuSnapshot.data!,
              );
            },
          );
        },
      ),
    ),
  );

  Widget _buildMenu(
    BuildContext context,
    ResolvedTable table,
    List<MenuCategory> categories,
  ) {
    final products = categories
        .expand((category) => category.products)
        .where((product) => product.available)
        .toList(growable: false);
    final visibleProducts = _selectedCategoryId == null
        ? products
        : categories
              .where((category) => category.id == _selectedCategoryId)
              .expand((category) => category.products)
              .where((product) => product.available)
              .toList(growable: false);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 840),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Row(
                children: [
                  const Icon(Icons.table_restaurant_outlined, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      table.label,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
            if (products.isEmpty)
              const Expanded(child: _EmptyMenu())
            else ...[
              SizedBox(
                height: 52,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: const Text('Todos'),
                        selected: _selectedCategoryId == null,
                        onSelected: (_) => setState(() {
                          _selectedCategoryId = null;
                        }),
                      ),
                    ),
                    for (final category in categories)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(category.name),
                          selected: _selectedCategoryId == category.id,
                          onSelected: (_) => setState(() {
                            _selectedCategoryId = category.id;
                          }),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: visibleProducts.isEmpty
                    ? const _EmptyCategory()
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                        itemCount: visibleProducts.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final product = visibleProducts[index];
                          return Card(
                            child: ListTile(
                              title: Text(product.name),
                              subtitle:
                                  product.description == null ||
                                      product.description!.trim().isEmpty
                                  ? null
                                  : Text(product.description!),
                              trailing: Text(
                                _formatPrice(product.price),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _error(Object? error, {required VoidCallback onRetry}) {
    final message = error is DioException
        ? ApiFailure.fromDio(error).message
        : error is ApiFailure
        ? error.message
        : 'Não foi possível carregar o cardápio. Tente novamente.';
    final notFound = error is DioException && error.response?.statusCode == 404;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(
              notFound
                  ? 'Este link de mesa é inválido ou está inativo.'
                  : message,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingMessage extends StatelessWidget {
  const _LoadingMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        Text(message),
      ],
    ),
  );
}

class _EmptyMenu extends StatelessWidget {
  const _EmptyMenu();

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.restaurant_menu, size: 48),
          SizedBox(height: 12),
          Text('Cardápio vazio'),
          SizedBox(height: 4),
          Text('Ainda não há produtos disponíveis.'),
        ],
      ),
    ),
  );
}

class _EmptyCategory extends StatelessWidget {
  const _EmptyCategory();

  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Nenhum produto disponível nesta categoria.'));
}

String _formatPrice(num price) {
  final cents = (price * 100).round();
  final whole = cents ~/ 100;
  final groupedWhole = whole.toString().replaceAllMapped(
    RegExp(r'(?<=\d)(?=(\d{3})+$)'),
    (_) => '.',
  );
  final fraction = (cents % 100).toString().padLeft(2, '0');
  return 'R\$ $groupedWhole,$fraction';
}
