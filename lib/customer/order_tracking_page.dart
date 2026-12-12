import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/api_client.dart';
import '../core/api_models.dart';
import '../core/money.dart';
import '../core/providers.dart';

class OrderTrackingPage extends ConsumerStatefulWidget {
  const OrderTrackingPage({required this.orderId, super.key});

  final String orderId;

  @override
  ConsumerState<OrderTrackingPage> createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends ConsumerState<OrderTrackingPage>
    with WidgetsBindingObserver {
  static const _background = Color(0xFFFAF6F2);
  static const _ink = Color(0xFF2D221E);
  static const _muted = Color(0xFF80746D);
  static const _border = Color(0xFFECE2D8);
  static const _blue = Color(0xFF203D8D);
  static const _blueBackground = Color(0xFFDCEAFF);
  OrderView? _order;
  String? _message;
  bool _loading = true;
  bool _busy = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) => _refresh());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refresh();
      _startTimer();
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _refresh() async {
    if (_busy) return;
    _busy = true;
    try {
      final token = await ref
          .read(credentialStoreProvider)
          .readTracking(widget.orderId);
      if (token == null || token.isEmpty) {
        if (mounted) {
          setState(
            () => _message = 'Acesso ao pedido não encontrado neste aparelho.',
          );
        }
        return;
      }
      final order = await ref
          .read(orderRepositoryProvider)
          .tracking(widget.orderId, token);
      if (mounted) {
        setState(() {
          _order = order;
          _message = null;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(
          () => _message = error is DioException
              ? error.response?.statusCode == 404
                    ? 'Pedido não encontrado ou acesso expirado.'
                    : ApiFailure.fromDio(error).message
              : 'Não foi possível consultar o pedido. Tente novamente.',
        );
      }
    } finally {
      _busy = false;
      if (mounted) setState(() => _loading = false);
    }
  }

  String _status(String value) => switch (value) {
    'PENDING_WAITRESS' => 'Aguardando atendimento',
    'SENT_TO_KITCHEN' => 'Recebido',
    'PREPARING' => 'Preparando',
    'READY' => 'Pronto',
    'DELIVERED' => 'Entregue na mesa',
    'CANCELLED' => 'Cancelado',
    _ => value,
  };

  int _statusStep(String value) => switch (value) {
    'SENT_TO_KITCHEN' => 0,
    'PREPARING' => 1,
    'READY' => 2,
    'DELIVERED' => 3,
    _ => -1,
  };

  String _statusDescription(String value) => switch (value) {
    'PENDING_WAITRESS' => 'O pedido aguarda atendimento.',
    'SENT_TO_KITCHEN' =>
      'A cozinha recebeu o seu pedido e vai começar em instantes.',
    'PREPARING' => 'A cozinha está preparando o seu pedido.',
    'READY' => 'Seu pedido está pronto para ser levado à mesa.',
    'DELIVERED' => 'Seu pedido foi entregue na mesa.',
    'CANCELLED' => 'Este pedido foi cancelado.',
    _ => 'Acompanhe as atualizações do seu pedido.',
  };

  Future<void> _backToMenu() async {
    final token = await ref
        .read(credentialStoreProvider)
        .readLatestTableToken();
    if (!mounted) return;
    if (token != null) {
      context.go('/mesa/${Uri.encodeComponent(token)}');
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  BoxDecoration get _cardDecoration => BoxDecoration(
    color: Colors.white,
    border: Border.all(color: _border),
    borderRadius: BorderRadius.circular(22),
    boxShadow: const [
      BoxShadow(color: Color(0x10000000), blurRadius: 4, offset: Offset(0, 2)),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final order = _order;
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 82,
        leadingWidth: 72,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(
            child: SizedBox.square(
              dimension: 44,
              child: IconButton.outlined(
                tooltip: 'Voltar',
                onPressed: _backToMenu,
                icon: const Icon(Icons.arrow_back, color: _ink),
                style: IconButton.styleFrom(backgroundColor: Colors.white),
              ),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Acompanhar pedido',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: _ink,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (order?.table != null)
              Text(
                order!.table!.label,
                style: const TextStyle(color: _muted, fontSize: 16),
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Atualizar status',
            onPressed: _busy ? null : _refresh,
            icon: const Icon(Icons.refresh, color: _ink),
          ),
        ],
      ),
      body: SafeArea(
        child: _loading && order == null
            ? const Center(child: CircularProgressIndicator())
            : LayoutBuilder(
                builder: (context, constraints) => RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: constraints.maxWidth >= 700 ? 32 : 20,
                      vertical: 20,
                    ),
                    children: [
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 680),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (_message != null) ...[
                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: _cardDecoration,
                                  child: Column(
                                    children: [
                                      Text(_message!),
                                      const SizedBox(height: 12),
                                      FilledButton(
                                        onPressed: _busy ? null : _refresh,
                                        child: const Text('Tentar novamente'),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                              if (order != null) ...[
                                _statusCard(order),
                                const SizedBox(height: 16),
                                _timelineCard(order),
                                const SizedBox(height: 16),
                                _itemsCard(order),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
      bottomNavigationBar: order == null
          ? null
          : SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                decoration: const BoxDecoration(
                  color: _background,
                  border: Border(top: BorderSide(color: _border)),
                ),
                child: Center(
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: OutlinedButton.icon(
                            onPressed: _backToMenu,
                            icon: const Icon(Icons.restaurant_menu),
                            label: const Text('Voltar ao cardápio'),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: _ink,
                              side: const BorderSide(color: _border),
                              textStyle: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: _cardDecoration,
                          child: Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Total',
                                  style: TextStyle(
                                    color: _ink,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  formatCents(order.totalCents),
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    color: _ink,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _statusCard(OrderView order) {
    final cancelled = order.status == 'CANCELLED';
    final current = _statusStep(order.status);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ANDAMENTO DO PEDIDO',
            style: TextStyle(
              color: _muted,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: cancelled ? const Color(0xFFFCE8E6) : _blueBackground,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  cancelled ? Icons.cancel_outlined : _stepIcon(current),
                  color: cancelled ? Colors.red : _blue,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    _status(order.status),
                    style: TextStyle(
                      color: cancelled ? Colors.red : _blue,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _statusDescription(order.status),
            style: const TextStyle(color: _muted, fontSize: 17, height: 1.4),
          ),
        ],
      ),
    );
  }

  IconData _stepIcon(int step) => switch (step) {
    1 => Icons.local_fire_department,
    2 => Icons.room_service,
    3 => Icons.check_circle,
    _ => Icons.receipt_long,
  };

  Widget _timelineCard(OrderView order) {
    final current = _statusStep(order.status);
    const labels = ['Recebido', 'Preparando', 'Pronto', 'Entregue na mesa'];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration,
      child: Column(
        children: [
          for (var index = 0; index < labels.length; index++) ...[
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: index <= current
                      ? _blueBackground
                      : const Color(0xFFF5F2EF),
                  child: Icon(
                    _stepIcon(index),
                    color: index <= current ? _blue : const Color(0xFFC4BFBA),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    labels[index],
                    style: TextStyle(
                      color: index <= current ? _ink : const Color(0xFFA9A4A0),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (index == current)
                  const Icon(Icons.check, color: _blue, size: 20),
              ],
            ),
            if (index < labels.length - 1) const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }

  Widget _itemsCard(OrderView order) => Container(
    padding: const EdgeInsets.all(20),
    decoration: _cardDecoration,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ITENS DO PEDIDO',
          style: TextStyle(
            color: _muted,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        if (order.items.isEmpty)
          const Text(
            'Nenhum item registrado.',
            style: TextStyle(color: _muted),
          ),
        for (var index = 0; index < order.items.length; index++) ...[
          if (index > 0) const Divider(height: 24, color: _border),
          _orderItem(order.items[index]),
        ],
      ],
    ),
  );

  Widget _orderItem(OrderItemView item) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFFF9E8E1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.restaurant, color: Color(0xFFC45639)),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          '${item.quantity}× ${item.name ?? item.productNameSnapshot ?? 'Item sem nome registrado'}',
          style: const TextStyle(
            color: _ink,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      const SizedBox(width: 8),
      Flexible(
        child: Text(
          formatCents(item.lineTotalCents),
          textAlign: TextAlign.right,
          style: const TextStyle(
            color: _ink,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );
}
