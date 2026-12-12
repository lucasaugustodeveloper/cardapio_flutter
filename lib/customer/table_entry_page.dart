import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api_client.dart';
import '../core/api_models.dart';
import '../core/credential_store.dart';
import '../core/money.dart';
import '../core/providers.dart';
import 'table_session_page.dart';

class TableEntryPage extends ConsumerStatefulWidget {
  const TableEntryPage({required this.token, this.customerName, super.key});

  final String token;
  final String? customerName;

  @override
  ConsumerState<TableEntryPage> createState() => _TableEntryPageState();
}

class _TableEntryPageState extends ConsumerState<TableEntryPage>
    with WidgetsBindingObserver {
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
  StoredTableParticipation? _participation;
  TableSession? _session;
  String? _customerName;
  bool _itemBusy = false;
  final Set<String> _unavailableIds = {};
  String? _latestOrderId;
  Timer? _sessionTimer;
  bool _sessionRefreshBusy = false;

  @override
  void dispose() {
    _sessionTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _search.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final providedName = widget.customerName?.trim();
    if (providedName != null && providedName.isNotEmpty) {
      _customerName = providedName;
    } else {
      _loadCustomerName();
    }
    WidgetsBinding.instance.addObserver(this);
    _table = _resolveTableAndLoadCategories();
    _loadLatestOrder();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshParticipation();
      _startSessionTimer();
    } else {
      _sessionTimer?.cancel();
    }
  }

  void _startSessionTimer() {
    if (_participation == null || _sessionTimer?.isActive == true) return;
    _sessionTimer = Timer.periodic(
      const Duration(seconds: 15),
      (_) => _refreshParticipation(),
    );
  }

  Future<void> _refreshParticipation() async {
    final participation = _participation;
    if (participation == null || _sessionRefreshBusy || _itemBusy) return;
    _sessionRefreshBusy = true;
    try {
      final session = await ref
          .read(tableRepositoryProvider)
          .session(participation.sessionId, participation.token);
      if (session.completed) {
        await ref
            .read(credentialStoreProvider)
            .clearTableParticipation(widget.token);
        if (mounted) {
          setState(() {
            _participation = null;
            _session = null;
            _cart.clear();
          });
        }
        _sessionTimer?.cancel();
      } else if (mounted) {
        _applySession(session, participation);
      }
    } catch (_) {
      // A última sessão permanece visível até a próxima consulta ou ação.
    } finally {
      _sessionRefreshBusy = false;
    }
  }

  Future<void> _loadLatestOrder() async {
    final id = await ref.read(credentialStoreProvider).readLatestOrderId();
    if (mounted) setState(() => _latestOrderId = id);
  }

  Future<void> _loadCustomerName() async {
    final name = await ref
        .read(credentialStoreProvider)
        .readTableCustomerName(widget.token);
    if (mounted && _customerName == null && name?.isNotEmpty == true) {
      setState(() => _customerName = name);
    }
  }

  Future<ResolvedTable> _resolveTableAndLoadCategories() async {
    late final ResolvedTable table;
    try {
      table = await ref.read(menuRepositoryProvider).resolveTable(widget.token);
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        await ref
            .read(credentialStoreProvider)
            .clearLatestTableToken(widget.token);
      }
      rethrow;
    }
    await ref.read(credentialStoreProvider).saveLatestTableToken(widget.token);
    final providedName = widget.customerName?.trim();
    if (providedName != null && providedName.isNotEmpty) {
      await ref
          .read(credentialStoreProvider)
          .saveTableCustomerName(widget.token, providedName);
    }
    if (mounted) {
      setState(() {
        _categories = _fetchCategories();
      });
      unawaited(_restoreParticipation());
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

  Future<void> _restoreParticipation() async {
    final saved = await ref
        .read(credentialStoreProvider)
        .readTableParticipation(widget.token);
    if (saved == null || !mounted) return;
    try {
      final session = await ref
          .read(tableRepositoryProvider)
          .session(saved.sessionId, saved.token);
      if (mounted && !session.completed) {
        _applySession(session, saved);
      } else if (session.completed) {
        await _rememberCustomerName(session, saved);
        await ref
            .read(credentialStoreProvider)
            .clearTableParticipation(widget.token);
        if (mounted) {
          setState(() {
            _participation = null;
            _session = null;
            _cart.clear();
          });
        }
        _sessionTimer?.cancel();
      }
    } on DioException catch (error) {
      if (mounted && error.response?.statusCode == 404) {
        await ref
            .read(credentialStoreProvider)
            .clearTableParticipation(widget.token);
      }
    }
  }

  void _applySession(
    TableSession session,
    StoredTableParticipation participation,
  ) {
    final own = session.participants
        .where((person) => person.id == participation.participantId)
        .firstOrNull;
    final ownName = own?.name.trim();
    if (ownName != null && ownName.isNotEmpty) {
      unawaited(
        ref
            .read(credentialStoreProvider)
            .saveTableCustomerName(widget.token, ownName)
            .catchError((Object _) {}),
      );
    }
    setState(() {
      if (ownName != null && ownName.isNotEmpty) _customerName = ownName;
      _session = session;
      _participation = participation;
      _cart.clear();
      for (final item in own?.items ?? <SessionItem>[]) {
        _cart[item.productId] = item.quantity;
      }
    });
    _startSessionTimer();
  }

  Future<void> _rememberCustomerName(
    TableSession session,
    StoredTableParticipation participation,
  ) async {
    final name = session.participants
        .where((person) => person.id == participation.participantId)
        .firstOrNull
        ?.name
        .trim();
    if (name == null || name.isEmpty) return;
    await ref
        .read(credentialStoreProvider)
        .saveTableCustomerName(widget.token, name);
    if (mounted) setState(() => _customerName = name);
  }

  Future<String?> _askName() async {
    final initial = widget.customerName?.trim() ?? '';
    final controller = TextEditingController(
      text: initial.length <= 120 ? initial : '',
    );
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Seu nome'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 120,
          decoration: const InputDecoration(labelText: 'Nome'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty && name.length <= 120) {
                Navigator.pop(context, name);
              }
            },
            child: const Text('Entrar na mesa'),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  Future<StoredTableParticipation?> _ensureParticipation() async {
    if (_participation case final current?) return current;
    final store = ref.read(credentialStoreProvider);
    final saved = await store.readTableParticipation(widget.token);
    if (saved != null) {
      try {
        final session = await ref
            .read(tableRepositoryProvider)
            .session(saved.sessionId, saved.token);
        if (!session.completed) {
          if (mounted) _applySession(session, saved);
          return saved;
        }
        await _rememberCustomerName(session, saved);
        await store.clearTableParticipation(widget.token);
      } on DioException catch (error) {
        if (error.response?.statusCode != 404) rethrow;
        await store.clearTableParticipation(widget.token);
      }
    }
    final initial = widget.customerName?.trim();
    final name = initial != null && initial.isNotEmpty && initial.length <= 120
        ? initial
        : await _askName();
    if (name == null || name.isEmpty || name.length > 120 || !mounted) {
      return null;
    }
    final joined = await ref
        .read(tableRepositoryProvider)
        .join(widget.token, name);
    final token = joined.participantToken;
    final id = joined.participantId;
    if (token == null || id == null) {
      throw StateError('Credencial de participação ausente.');
    }
    final participation = StoredTableParticipation(
      sessionId: joined.sessionId,
      participantId: id,
      token: token,
    );
    await ref
        .read(credentialStoreProvider)
        .saveTableParticipation(
          tableToken: widget.token,
          participation: participation,
        );
    await store.saveTableCustomerName(widget.token, name);
    if (mounted) setState(() => _customerName = name);
    if (mounted) _applySession(joined, participation);
    return participation;
  }

  Future<void> _addProduct(MenuProduct product) async {
    if (_itemBusy || _sessionRefreshBusy) return;
    setState(() => _itemBusy = true);
    try {
      final participation = await _ensureParticipation();
      if (participation == null) return;
      final quantity = (_cart[product.id] ?? 0) + 1;
      if (quantity > 99) return;
      final session = await ref
          .read(tableRepositoryProvider)
          .setItem(
            participation.sessionId,
            participation.token,
            product.id,
            quantity,
          );
      if (mounted) _applySession(session, participation);
    } catch (error) {
      if (error is DioException && error.response?.statusCode == 409) {
        final data = error.response?.data;
        if (data is Map && data['unavailableProductIds'] is List) {
          _unavailableIds.addAll(
            (data['unavailableProductIds'] as List).whereType<String>(),
          );
        }
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _unavailableIds.contains(product.id)
                  ? '${product.name} está indisponível. Escolha outro item.'
                  : error is DioException
                  ? ApiFailure.fromDio(error).message
                  : 'Não foi possível adicionar o item. Tente novamente.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _itemBusy = false);
    }
  }

  Future<void> _decreaseProduct(MenuProduct product) async {
    final participation = _participation;
    final quantity = _cart[product.id] ?? 0;
    if (_itemBusy ||
        _sessionRefreshBusy ||
        participation == null ||
        quantity == 0) {
      return;
    }
    final ownItems = _session?.participants
        .where((person) => person.id == participation.participantId)
        .expand((person) => person.items);
    final item = ownItems
        ?.where((item) => item.productId == product.id)
        .firstOrNull;
    if (item == null) return;
    setState(() => _itemBusy = true);
    try {
      final repository = ref.read(tableRepositoryProvider);
      final session = quantity == 1
          ? await repository.removeItem(
              participation.sessionId,
              participation.token,
              item.id,
            )
          : await repository.setItem(
              participation.sessionId,
              participation.token,
              product.id,
              quantity - 1,
            );
      if (mounted) _applySession(session, participation);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              error is DioException
                  ? ApiFailure.fromDio(error).message
                  : 'Não foi possível atualizar o item. Tente novamente.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _itemBusy = false);
    }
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
    final cartCount = _cart.values.fold<int>(0, (sum, count) => sum + count);
    final ownItems =
        _session?.participants
            .where((person) => person.id == _participation?.participantId)
            .expand((person) => person.items) ??
        <SessionItem>[];
    final cartTotalCents = ownItems.fold<int>(
      0,
      (sum, item) => sum + item.lineTotalCents,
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
                                  _customerName?.isNotEmpty == true
                                      ? 'Olá, $_customerName'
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
                              _customerName?.isNotEmpty == true
                                  ? _customerName![0].toUpperCase()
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
                      if (_participation != null)
                        TextButton.icon(
                          onPressed: _openSession,
                          icon: const Icon(Icons.groups_outlined),
                          label: const Text('Pedido da mesa'),
                        ),
                      if (_session != null)
                        Text(
                          'Total da mesa: ${formatCents(_session!.totalCents)}',
                        ),
                      if (_latestOrderId != null)
                        TextButton.icon(
                          onPressed: () => context.push(
                            '/acompanhar/${Uri.encodeComponent(_latestOrderId!)}',
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: const Text('Acompanhar último pedido'),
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
                      onTap: _showCart,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: _accent,
                              radius: 16,
                              child: Icon(
                                Icons.receipt_long,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Meu pedido',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '$cartCount ${cartCount == 1 ? 'item' : 'itens'}',
                                      style: const TextStyle(
                                        color: Color(0xFFD8D0CB),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      formatCents(cartTotalCents),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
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
    final available =
        product.available && !_unavailableIds.contains(product.id);
    final quantity = _cart[product.id] ?? 0;
    return InkWell(
      onTap: () => _showDetail(product),
      child: Container(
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _formatPrice(product.price),
                        style: TextStyle(
                          color: available ? _ink : const Color(0xFFADA7A2),
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (quantity > 0) ...[
                            IconButton.outlined(
                              tooltip: 'Diminuir ${product.name}',
                              onPressed: _itemBusy || _sessionRefreshBusy
                                  ? null
                                  : () => _decreaseProduct(product),
                              style: IconButton.styleFrom(
                                foregroundColor: _accent,
                                minimumSize: const Size(40, 40),
                              ),
                              icon: const Icon(Icons.remove),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: Text(
                                '$quantity',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                          IconButton.filled(
                            tooltip: available
                                ? 'Adicionar ${product.name}'
                                : '${product.name} esgotado',
                            onPressed:
                                available &&
                                    !_itemBusy &&
                                    !_sessionRefreshBusy &&
                                    quantity < 99 &&
                                    !_unavailableIds.contains(product.id)
                                ? () => _addProduct(product)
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
                ],
              ),
            ),
          ],
        ),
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

  void _showCart() => _openSession();

  void _openSession() {
    final participation = _participation;
    if (participation == null) return;
    context
        .push(
          '/sessao/${Uri.encodeComponent(participation.sessionId)}',
          extra: TableSessionRouteData(
            tableToken: widget.token,
            participation: participation,
          ),
        )
        .then((_) => _restoreParticipation());
  }

  void _showDetail(MenuProduct product) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(product.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product.description?.trim().isNotEmpty == true)
              Text(product.description!),
            const SizedBox(height: 12),
            Text(formatCents(priceCents(product.price))),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
          if (product.available && !_unavailableIds.contains(product.id))
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                _addProduct(product);
              },
              child: const Text('Adicionar'),
            ),
        ],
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
            if (notFound) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => context.go('/'),
                child: const Text('Usar outra mesa'),
              ),
            ],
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
