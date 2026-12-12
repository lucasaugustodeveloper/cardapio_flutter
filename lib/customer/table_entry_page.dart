import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api_client.dart';
import '../core/api_models.dart';
import '../core/providers.dart';

class TableEntryPage extends ConsumerStatefulWidget {
  const TableEntryPage({required this.token, this.customerName, super.key});

  final String token;
  final String? customerName;

  @override
  ConsumerState<TableEntryPage> createState() => _TableEntryPageState();
}

class _TableEntryPageState extends ConsumerState<TableEntryPage> {
  static const _background = Color(0xFFFAF6F2);
  static const _ink = Color(0xFF2D221E);
  static const _muted = Color(0xFF80746D);
  static const _accent = Color(0xFFC45639);
  static const _border = Color(0xFFECE2D8);

  late Future<ResolvedTable> _table;
  Future<List<MenuCategory>>? _categories;
  String? _selectedCategoryId;
  final _search = TextEditingController();
  final Map<String, int> _cart = {};

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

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
    backgroundColor: _background,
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
        .toList();
    final query = _search.text.trim().toLowerCase();
    final visibleProducts = categories
        .where(
          (category) =>
              _selectedCategoryId == null || category.id == _selectedCategoryId,
        )
        .expand((category) => category.products)
        .where(
          (product) =>
              query.isEmpty ||
              product.name.toLowerCase().contains(query) ||
              (product.description?.toLowerCase().contains(query) ?? false),
        )
        .toList();
    final cartProducts = products.where(
      (product) => _cart.containsKey(product.id),
    );
    final cartCount = _cart.values.fold<int>(0, (sum, count) => sum + count);
    final cartTotal = cartProducts.fold<num>(
      0,
      (sum, product) => sum + product.price * _cart[product.id]!,
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 840),
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  table.label.toUpperCase(),
                                  style: const TextStyle(
                                    color: _muted,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.customerName?.trim().isNotEmpty == true
                                      ? 'Olá, ${widget.customerName!.trim()}'
                                      : 'Olá!',
                                  style: const TextStyle(
                                    color: _ink,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: const Color(0xFFFAE8E0),
                            child: Text(
                              widget.customerName?.trim().isNotEmpty == true
                                  ? widget.customerName!.trim()[0].toUpperCase()
                                  : '•',
                              style: const TextStyle(
                                color: _accent,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: _search,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Buscar pratos e bebidas',
                          hintStyle: const TextStyle(color: _muted),
                          prefixIcon: const Icon(Icons.search, color: _muted),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: const BorderSide(color: _border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: const BorderSide(color: _border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: const BorderSide(color: _accent),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _categoryChip('Todos', null),
                      for (final category in categories)
                        _categoryChip(category.name, category.id),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: _border),
                Expanded(
                  child: products.isEmpty
                      ? const _EmptyMenu()
                      : visibleProducts.isEmpty
                      ? const _EmptyCategory()
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(
                            20,
                            16,
                            20,
                            cartCount > 0 ? 100 : 24,
                          ),
                          itemCount: visibleProducts.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) =>
                              _productCard(visibleProducts[index]),
                        ),
                ),
              ],
            ),
            if (cartCount > 0)
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: SafeArea(
                  top: false,
                  child: Material(
                    color: _ink,
                    borderRadius: BorderRadius.circular(40),
                    elevation: 6,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(40),
                      onTap: () => _showCart(products),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: _accent,
                              radius: 20,
                              child: Icon(
                                Icons.receipt_long,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text(
                                'Meu pedido',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                            Text(
                              '$cartCount ${cartCount == 1 ? 'item' : 'itens'}',
                              style: const TextStyle(
                                color: Color(0xFFD8D0CB),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              _formatPrice(cartTotal),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(String label, String? id) {
    final selected = _selectedCategoryId == id;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _selectedCategoryId = id),
        showCheckmark: false,
        backgroundColor: Colors.white,
        selectedColor: _accent,
        labelStyle: TextStyle(
          color: selected ? Colors.white : _ink,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(color: selected ? _accent : _border),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      ),
    );
  }

  Widget _productCard(MenuProduct product) {
    final available = product.available;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: available
                  ? const Color(0xFFFAE8E0)
                  : const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              available ? Icons.restaurant : Icons.restaurant_menu,
              size: 35,
              color: available ? _accent : const Color(0xFFC4C4C4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: available ? _ink : const Color(0xFF898481),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (product.description?.trim().isNotEmpty == true) ...[
                  const SizedBox(height: 4),
                  Text(
                    product.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: available ? _muted : const Color(0xFFADA7A2),
                      fontSize: 13,
                      height: 1.3,
                    ),
                  ),
                ],
                if (!available) ...[
                  const SizedBox(height: 8),
                  _tag(
                    '⊘ ESGOTADO',
                    const Color(0xFFF0F0F0),
                    const Color(0xFF929292),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _formatPrice(product.price),
                        style: TextStyle(
                          color: available ? _ink : const Color(0xFFADA7A2),
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton.filled(
                      tooltip: available
                          ? 'Adicionar ${product.name}'
                          : '${product.name} esgotado',
                      onPressed: available
                          ? () => setState(
                              () => _cart.update(
                                product.id,
                                (count) => count + 1,
                                ifAbsent: () => 1,
                              ),
                            )
                          : null,
                      style: IconButton.styleFrom(
                        backgroundColor: _accent,
                        disabledBackgroundColor: const Color(0xFFF3EEE9),
                        foregroundColor: Colors.white,
                        disabledForegroundColor: const Color(0xFFADA7A2),
                        minimumSize: const Size(44, 44),
                      ),
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(String label, Color background, Color foreground) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: foreground,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  void _showCart(List<MenuProduct> products) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, updateSheet) {
          final selected = products
              .where((product) => _cart.containsKey(product.id))
              .toList();
          final total = selected.fold<num>(
            0,
            (sum, product) => sum + product.price * _cart[product.id]!,
          );
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Meu pedido',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  for (final product in selected)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(product.name),
                      subtitle: Text(
                        '${_cart[product.id]} × ${_formatPrice(product.price)}',
                      ),
                      trailing: IconButton(
                        tooltip: 'Remover um ${product.name}',
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          setState(() {
                            final count = _cart[product.id]!;
                            if (count == 1) {
                              _cart.remove(product.id);
                            } else {
                              _cart[product.id] = count - 1;
                            }
                          });
                          updateSheet(() {});
                          if (_cart.isEmpty) Navigator.of(context).pop();
                        },
                      ),
                    ),
                  const Divider(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Total: ${_formatPrice(total)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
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
