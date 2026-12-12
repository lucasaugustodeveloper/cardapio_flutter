import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api_client.dart';
import '../core/api_models.dart';
import '../core/money.dart';
import '../core/providers.dart';

class SalonPage extends ConsumerStatefulWidget {
  const SalonPage({super.key});

  @override
  ConsumerState<SalonPage> createState() => _SalonPageState();
}

class _SalonPageState extends ConsumerState<SalonPage> {
  static const _background = Color(0xFFFAF6F2);
  static const _ink = Color(0xFF2D221E);
  static const _muted = Color(0xFF80746D);
  static const _border = Color(0xFFECE2D8);
  static const _terracotta = Color(0xFFC95738);

  List<OrderView> _orders = const [];
  String? _error;
  bool _loading = true;
  bool _refreshing = false;
  String _filter = 'Todas';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load({bool refresh = false}) async {
    if (_refreshing) return;
    _refreshing = true;
    if (mounted) {
      setState(() {
        if (refresh) _loading = false;
        _error = null;
      });
    }
    try {
      final orders = await ref.read(orderRepositoryProvider).staffQueue();
      if (mounted) {
        setState(() {
          _orders = orders;
          _error = null;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is DioException
              ? ApiFailure.fromDio(error).message
              : 'Não foi possível carregar as mesas. Tente novamente.';
        });
      }
    } finally {
      _refreshing = false;
      if (mounted) setState(() => _loading = false);
    }
  }

  List<_SalonTable> get _openTables {
    final grouped = <String, List<OrderView>>{};
    final labels = <String, String>{};
    for (final order in _orders) {
      final table = order.table;
      if (table == null) continue;
      grouped.putIfAbsent(table.id, () => []).add(order);
      labels[table.id] = table.label;
    }
    final tables = grouped.entries
        .map((entry) => _SalonTable(labels[entry.key]!, entry.value))
        .where((table) => table.activeOrders.isNotEmpty)
        .toList();
    tables.sort((a, b) {
      final aNumber = int.tryParse(a.label.replaceAll(RegExp(r'\D'), ''));
      final bNumber = int.tryParse(b.label.replaceAll(RegExp(r'\D'), ''));
      if (aNumber != null && bNumber != null) return aNumber.compareTo(bNumber);
      return a.label.compareTo(b.label);
    });
    return tables;
  }

  List<_SalonTable> _filteredTables(List<_SalonTable> tables) =>
      switch (_filter) {
        'Aguardando' =>
          tables.where((table) => table.count('PENDING_WAITRESS') > 0).toList(),
        'Em preparo' =>
          tables.where((table) => table.preparingCount > 0).toList(),
        'Prontas' => tables.where((table) => table.count('READY') > 0).toList(),
        _ => tables,
      };

  @override
  Widget build(BuildContext context) {
    final tables = _openTables;
    final visibleTables = _filteredTables(tables);
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text('Salão', style: TextStyle(color: _ink)),
        actions: [
          IconButton(
            tooltip: 'Atualizar mesas',
            onPressed: _refreshing ? null : () => _load(refresh: true),
            icon: const Icon(Icons.refresh, color: _ink),
          ),
          IconButton(
            tooltip: 'Sair',
            onPressed: () => ref.read(sessionProvider.notifier).logout(),
            icon: const Icon(Icons.logout, color: _ink),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) => RefreshIndicator(
            onRefresh: () => _load(refresh: true),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                constraints.maxWidth >= 760 ? 32 : 20,
                18,
                constraints.maxWidth >= 760 ? 32 : 20,
                28,
              ),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 820),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _heading(tables.length),
                        const SizedBox(height: 24),
                        _filters(tables),
                        const SizedBox(height: 24),
                        if (_loading)
                          const Padding(
                            padding: EdgeInsets.all(48),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        else if (_error != null)
                          _errorCard()
                        else if (visibleTables.isEmpty)
                          _emptyState(tables.isEmpty)
                        else
                          ...visibleTables.map(
                            (table) => Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: _tableCard(context, table),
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
    );
  }

  Widget _heading(int tableCount) => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      const Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SALÃO · EQUIPE',
              style: TextStyle(
                color: _muted,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Mesas abertas',
              style: TextStyle(
                color: _ink,
                fontSize: 29,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(bottom: 3),
        child: Text(
          '$tableCount ${tableCount == 1 ? 'mesa' : 'mesas'}',
          style: const TextStyle(
            color: _terracotta,
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );

  Widget _filters(List<_SalonTable> tables) {
    final counts = <String, int>{
      'Todas': tables.length,
      'Aguardando': tables
          .where((table) => table.count('PENDING_WAITRESS') > 0)
          .length,
      'Em preparo': tables.where((table) => table.preparingCount > 0).length,
      'Prontas': tables.where((table) => table.count('READY') > 0).length,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: counts.entries.map((entry) {
          final selected = _filter == entry.key;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text('${entry.key} (${entry.value})'),
              selected: selected,
              onSelected: (_) => setState(() => _filter = entry.key),
              showCheckmark: false,
              labelStyle: TextStyle(
                color: selected ? Colors.white : _ink,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              backgroundColor: Colors.white,
              selectedColor: _ink,
              side: BorderSide(color: selected ? _ink : _border),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              shape: const StadiumBorder(),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _tableCard(BuildContext context, _SalonTable table) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(22),
    child: InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => _openTable(context, table),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          border: Border.all(color: _border),
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x10000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 76,
                  height: 76,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _terracotta,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    _tableNumber(table.label),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        table.label.toLowerCase().startsWith('mesa ')
                            ? table.label
                            : 'Mesa ${table.label}',
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${table.activeOrders.length} ${table.activeOrders.length == 1 ? 'pedido' : 'pedidos'}',
                        style: const TextStyle(color: _muted, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: _muted, size: 30),
              ],
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 9,
              runSpacing: 9,
              children: [
                if (table.count('PENDING_WAITRESS') > 0)
                  _statusBadge(
                    table.count('PENDING_WAITRESS'),
                    'para aprovar',
                    Icons.notifications,
                    const Color(0xFFDCEAFF),
                    const Color(0xFF203D8D),
                  ),
                if (table.preparingCount > 0)
                  _statusBadge(
                    table.preparingCount,
                    'em preparo',
                    Icons.soup_kitchen,
                    const Color(0xFFFFF2C7),
                    const Color(0xFF9A410B),
                  ),
                if (table.count('READY') > 0)
                  _statusBadge(
                    table.count('READY'),
                    table.count('READY') == 1 ? 'pronto' : 'prontos',
                    Icons.check_circle,
                    const Color(0xFFDCFBE8),
                    const Color(0xFF17683A),
                  ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Divider(height: 1, color: _border),
            ),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Total da mesa',
                    style: TextStyle(color: _muted, fontSize: 17),
                  ),
                ),
                Text(
                  formatCents(table.totalCents),
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  Widget _statusBadge(
    int count,
    String label,
    IconData icon,
    Color background,
    Color foreground,
  ) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(24),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: foreground),
        const SizedBox(width: 7),
        Text(
          '$count $label',
          style: TextStyle(
            color: foreground,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );

  Widget _errorCard() => Card(
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(_error!, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _refreshing ? null : () => _load(refresh: true),
            icon: const Icon(Icons.refresh),
            label: const Text('Tentar novamente'),
          ),
        ],
      ),
    ),
  );

  Widget _emptyState(bool noOpenTables) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 54),
    child: Column(
      children: [
        Icon(Icons.table_restaurant_outlined, size: 42, color: _muted),
        const SizedBox(height: 12),
        Text(
          noOpenTables ? 'Nenhuma mesa aberta' : 'Nenhuma mesa neste filtro',
          style: const TextStyle(
            color: _ink,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'As mesas com pedidos ativos vão aparecer aqui.',
          textAlign: TextAlign.center,
          style: TextStyle(color: _muted),
        ),
      ],
    ),
  );

  Future<void> _openTable(BuildContext context, _SalonTable table) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) =>
            SalonTableOrdersPage(tableLabel: table.label, orders: table.orders),
      ),
    );
    if (mounted) await _load(refresh: true);
  }

  String _tableNumber(String label) {
    final number = RegExp(r'\d+').firstMatch(label)?.group(0);
    return number ?? label;
  }
}

class _SalonTable {
  const _SalonTable(this.label, this.orders);

  final String label;
  final List<OrderView> orders;

  List<OrderView> get activeOrders => orders
      .where(
        (order) => order.status != 'DELIVERED' && order.status != 'CANCELLED',
      )
      .toList();

  int count(String status) =>
      activeOrders.where((order) => order.status == status).length;

  int get preparingCount => count('SENT_TO_KITCHEN') + count('PREPARING');

  int get totalCents => activeOrders.fold(
    0,
    (total, order) => total + (order.totalCents ?? order.subtotalCents ?? 0),
  );
}

class SalonTableOrdersPage extends ConsumerStatefulWidget {
  const SalonTableOrdersPage({
    required this.tableLabel,
    required this.orders,
    super.key,
  });

  final String tableLabel;
  final List<OrderView> orders;

  @override
  ConsumerState<SalonTableOrdersPage> createState() =>
      _SalonTableOrdersPageState();
}

class _SalonTableOrdersPageState extends ConsumerState<SalonTableOrdersPage> {
  static const _background = Color(0xFFFAF6F2);
  static const _ink = Color(0xFF2D221E);
  static const _muted = Color(0xFF80746D);
  static const _border = Color(0xFFECE2D8);
  static const _terracotta = Color(0xFFC95738);
  static const _blue = Color(0xFFDCEAFF);
  static const _blueInk = Color(0xFF203D8D);
  static const _amber = Color(0xFFFFF2C7);
  static const _amberInk = Color(0xFF9A410B);
  static const _green = Color(0xFFDCFBE8);
  static const _greenInk = Color(0xFF17683A);
  static const _red = Color(0xFFFFE1E1);
  static const _redInk = Color(0xFFA51E1E);

  late List<OrderView> _orders;
  final Set<String> _busyOrders = {};
  bool _approvingAll = false;

  @override
  void initState() {
    super.initState();
    _orders = List.of(widget.orders)
      ..sort((a, b) {
        final statusOrder = _statusRank(a.status)
            .compareTo(_statusRank(b.status));
        if (statusOrder != 0) return statusOrder;
        final aTime = a.createdAt;
        final bTime = b.createdAt;
        if (aTime == null || bTime == null) return 0;
        return bTime.compareTo(aTime);
      });
  }

  int _statusRank(String status) => switch (status) {
    'PENDING_WAITRESS' => 0,
    'SENT_TO_KITCHEN' || 'PREPARING' => 1,
    'READY' => 2,
    'DELIVERED' => 3,
    'CANCELLED' => 4,
    _ => 5,
  };

  int get _pendingCount =>
      _orders.where((order) => order.status == 'PENDING_WAITRESS').length;

  @override
  Widget build(BuildContext context) {
    final tableName = widget.tableLabel.toUpperCase().startsWith('MESA ')
        ? widget.tableLabel
        : 'Mesa ${widget.tableLabel}';
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
              child: Align(
                alignment: Alignment.center,
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 820),
                  child: SizedBox(
                    height: 100,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          child: SizedBox.square(
                            dimension: 40,
                            child: IconButton(
                              tooltip: 'Voltar',
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.arrow_back, color: _ink),
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.white,
                                side: const BorderSide(color: _border),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 13,
                          left: 48,
                          child: Text(
                            '${tableName.toUpperCase()} · GARÇOM',
                            style: const TextStyle(
                              color: _muted,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.3,
                            ),
                          ),
                        ),
                        const Positioned(
                          left: 0,
                          bottom: 0,
                          child: Text(
                            'Aprovar\npedidos',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                              height: 1.16,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 3,
                          child: Text(
                            '$_pendingCount aguardando aprovação',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: _terracotta,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const Divider(height: 1, color: _border),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final horizontalPadding = constraints.maxWidth > 820
                      ? (constraints.maxWidth - 780) / 2
                      : 20.0;
                  return ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      17,
                      horizontalPadding,
                      24,
                    ),
                    itemCount: _orders.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 17),
                    itemBuilder: (context, index) => _orderCard(_orders[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _pendingCount == 0
          ? null
          : SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                decoration: const BoxDecoration(
                  color: _background,
                  border: Border(top: BorderSide(color: _border)),
                ),
                child: Align(
                  alignment: Alignment.center,
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 780),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton.icon(
                        onPressed: _approvingAll || _busyOrders.isNotEmpty
                            ? null
                            : _approveAll,
                        icon: _approvingAll
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.done_all),
                        label: Text('Aprovar todos ($_pendingCount)'),
                        style: FilledButton.styleFrom(
                          backgroundColor: _terracotta,
                          foregroundColor: Colors.white,
                          textStyle: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                          shape: const StadiumBorder(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _orderCard(OrderView order) {
    final pending = order.status == 'PENDING_WAITRESS';
    final cancelled = order.status == 'CANCELLED';
    final customerName =
        order.tableOrderParticipant?.name ??
        order.customerName ??
        order.items.firstOrNull?.participantNameSnapshot ??
        'Cliente';
    final total = order.totalCents ?? order.subtotalCents;
    final (status, icon, background, foreground) = switch (order.status) {
      'PENDING_WAITRESS' => ('Recebido', Icons.notifications, _blue, _blueInk),
      'SENT_TO_KITCHEN' => ('Recebido', Icons.notifications, _blue, _blueInk),
      'PREPARING' => ('Preparando', Icons.soup_kitchen, _amber, _amberInk),
      'READY' => ('Pronto', Icons.check_circle, _green, _greenInk),
      'CANCELLED' => ('Cancelado', Icons.cancel, _red, _redInk),
      'DELIVERED' => ('Entregue', Icons.check_circle, _green, _greenInk),
      _ => (order.status, Icons.info, _blue, _blueInk),
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xFFFCE9E3),
                child: Text(
                  customerName.isEmpty ? '?' : customerName[0].toUpperCase(),
                  style: const TextStyle(
                    color: _terracotta,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  customerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                _timeLabel(order.createdAt),
                style: const TextStyle(color: _muted, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: foreground, size: 14),
                  const SizedBox(width: 7),
                  Text(
                    status,
                    style: TextStyle(
                      color: foreground,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 9),
          ...order.items.map((item) {
            final name = item.productNameSnapshot ?? item.name ?? 'Item';
            return Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '${item.quantity}× $name',
                style: TextStyle(
                  color: cancelled ? _muted : _ink,
                  fontSize: 16,
                  decoration: cancelled ? TextDecoration.lineThrough : null,
                ),
              ),
            );
          }),
          if (order.items.any(
            (item) => item.observation?.isNotEmpty == true,
          )) ...[
            const SizedBox(height: 6),
            ...order.items
                .where((item) => item.observation?.isNotEmpty == true)
                .map(
                  (item) => Text(
                    'Obs.: ${item.observation}',
                    style: const TextStyle(color: _muted, fontSize: 14),
                  ),
                ),
          ],
          if (total != null) ...[
            const SizedBox(height: 8),
            Text(
              formatCents(total),
              style: TextStyle(
                color: _muted,
                fontSize: 15,
                decoration: cancelled ? TextDecoration.lineThrough : null,
              ),
            ),
          ],
          if (pending) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _busyOrders.contains(order.id) || _approvingAll
                        ? null
                        : () => _changeStatus(order, 'CANCELLED'),
                    icon: const Icon(Icons.close),
                    label: const Text('Recusar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFC51F1A),
                      side: const BorderSide(
                        color: Color(0xFFFFA1A1),
                        width: 2,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      minimumSize: const Size(0, 48),
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _busyOrders.contains(order.id) || _approvingAll
                        ? null
                        : () => _changeStatus(order, 'SENT_TO_KITCHEN'),
                    icon: _busyOrders.contains(order.id)
                        ? const SizedBox.square(
                            dimension: 17,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check),
                    label: const Text('Aprovar'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _terracotta,
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      minimumSize: const Size(0, 48),
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _timeLabel(DateTime? dateTime) {
    if (dateTime == null) return '';
    final local = dateTime.toLocal();
    return '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _changeStatus(OrderView order, String status) async {
    setState(() => _busyOrders.add(order.id));
    try {
      await ref.read(orderRepositoryProvider).updateStatus(order.id, status);
      if (!mounted) return;
      setState(() {
        _orders = _orders
            .map(
              (current) => current.id == order.id
                  ? current.copyWith(status: status)
                  : current,
            )
            .toList();
      });
    } catch (error) {
      if (mounted) _showActionError(error);
    } finally {
      if (mounted) setState(() => _busyOrders.remove(order.id));
    }
  }

  Future<void> _approveAll() async {
    final pending = _orders
        .where((order) => order.status == 'PENDING_WAITRESS')
        .toList();
    if (pending.isEmpty) return;
    setState(() => _approvingAll = true);
    var approved = 0;
    Object? failure;
    for (final order in pending) {
      try {
        await ref
            .read(orderRepositoryProvider)
            .updateStatus(order.id, 'SENT_TO_KITCHEN');
        if (!mounted) return;
        setState(() {
          _orders = _orders
              .map(
                (current) => current.id == order.id
                    ? current.copyWith(status: 'SENT_TO_KITCHEN')
                    : current,
              )
              .toList();
        });
        approved++;
      } catch (error) {
        failure = error;
      }
    }
    if (mounted) {
      setState(() => _approvingAll = false);
      if (failure != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '$approved pedidos aprovados. ${_actionErrorMessage(failure)}',
            ),
          ),
        );
      }
    }
  }

  void _showActionError(Object error) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_actionErrorMessage(error))));
  }

  String _actionErrorMessage(Object error) => error is DioException
      ? ApiFailure.fromDio(error).message
      : 'Não foi possível atualizar o pedido. Atualize a fila e tente novamente.';
}
