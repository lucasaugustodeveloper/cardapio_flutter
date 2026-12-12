import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    'SENT_TO_KITCHEN' => 'Enviado à cozinha',
    'PREPARING' => 'Em preparo',
    'READY' => 'Pronto',
    'DELIVERED' => 'Entregue',
    'CANCELLED' => 'Cancelado',
    _ => value,
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Acompanhar pedido'),
      actions: [
        IconButton(
          tooltip: 'Atualizar status',
          onPressed: _busy ? null : _refresh,
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: SafeArea(
      child: _loading && _order == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (_message != null) ...[
                  Text(_message!),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _busy ? null : _refresh,
                    child: const Text('Tentar novamente'),
                  ),
                ],
                if (_order case final order?) ...[
                  Text(
                    _status(order.status),
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  for (final item in order.items)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        item.name ??
                            item.productNameSnapshot ??
                            'Item sem nome registrado',
                      ),
                      subtitle: Text(
                        '${item.quantity} × ${formatCents(item.unitPriceCents)}',
                      ),
                      trailing: Text(formatCents(item.lineTotalCents)),
                    ),
                  const Divider(),
                  Text(
                    'Total: ${formatCents(order.totalCents)}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ],
            ),
    ),
  );
}
