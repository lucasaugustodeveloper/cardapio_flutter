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

class TableSessionRouteData {
  const TableSessionRouteData({
    required this.tableToken,
    required this.participation,
  });

  final String tableToken;
  final StoredTableParticipation participation;
}

class TableSessionLaunchPage extends ConsumerWidget {
  const TableSessionLaunchPage({
    required this.sessionId,
    this.routeData,
    super.key,
  });

  final String sessionId;
  final TableSessionRouteData? routeData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (routeData case final data?) {
      return TableSessionPage(
        sessionId: sessionId,
        participantId: data.participation.participantId,
        participantToken: data.participation.token,
        tableToken: data.tableToken,
      );
    }
    return FutureBuilder<(String, StoredTableParticipation)?>(
      future: ref
          .read(credentialStoreProvider)
          .readSessionParticipation(sessionId),
      builder: (context, snapshot) {
        if (!snapshot.hasData &&
            snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final saved = snapshot.data;
        if (saved == null) {
          return const Scaffold(
            body: Center(
              child: Text('Participação não encontrada neste aparelho.'),
            ),
          );
        }
        return TableSessionPage(
          sessionId: sessionId,
          participantId: saved.$2.participantId,
          participantToken: saved.$2.token,
          tableToken: saved.$1,
        );
      },
    );
  }
}

class TableSessionPage extends ConsumerStatefulWidget {
  const TableSessionPage({
    required this.sessionId,
    required this.participantId,
    required this.participantToken,
    required this.tableToken,
    super.key,
  });

  final String sessionId;
  final String participantId;
  final String participantToken;
  final String tableToken;

  @override
  ConsumerState<TableSessionPage> createState() => _TableSessionPageState();
}

class _TableSessionPageState extends ConsumerState<TableSessionPage>
    with WidgetsBindingObserver {
  TableSession? _session;
  Object? _error;
  String? _notice;
  bool _busy = false;
  bool _loading = true;
  Timer? _refreshTimer;
  final Set<String> _unavailableIds = {};

  void _captureUnavailable(Object error) {
    if (error is! DioException || error.response?.statusCode != 409) return;
    final data = error.response?.data;
    if (data is Map && data['unavailableProductIds'] is List) {
      _unavailableIds.addAll(
        (data['unavailableProductIds'] as List).whereType<String>(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
    _startTimer();
  }

  void _startTimer() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 15),
      (_) => _refresh(silent: true),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refresh();
      _startTimer();
    } else {
      _refreshTimer?.cancel();
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _refresh({bool silent = false}) async {
    if (_busy) return;
    _busy = true;
    if (!silent && mounted) setState(() => _loading = true);
    try {
      final value = await ref
          .read(tableRepositoryProvider)
          .session(widget.sessionId, widget.participantToken);
      if (mounted) {
        setState(() {
          _session = value;
          _error = null;
          _loading = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _loading = false;
        });
      }
    } finally {
      _busy = false;
    }
  }

  Future<void> _change(Future<TableSession> Function() action) async {
    if (_busy) return;
    _busy = true;
    setState(() {
      _notice = null;
      _error = null;
    });
    try {
      final value = await action();
      if (mounted) setState(() => _session = value);
    } catch (error) {
      _captureUnavailable(error);
      if (mounted) setState(() => _error = error);
      if (error is DioException && error.response?.statusCode == 409) {
        await _refreshAfterConflict();
      }
    } finally {
      _busy = false;
      if (mounted) setState(() {});
    }
  }

  Future<void> _refreshAfterConflict() async {
    try {
      final value = await ref
          .read(tableRepositoryProvider)
          .session(widget.sessionId, widget.participantToken);
      if (mounted) setState(() => _session = value);
    } catch (_) {}
  }

  Future<void> _confirm() async {
    final session = _session;
    if (session == null || session.totalCents <= 0 || _busy) return;
    _busy = true;
    setState(() {
      _error = null;
      _notice = null;
    });
    try {
      final result = await ref
          .read(tableRepositoryProvider)
          .confirm(widget.sessionId, widget.participantToken, session.revision);
      if (!mounted) return;
      if (result.order case final order?) {
        final token = order.trackingToken;
        if (token != null && token.isNotEmpty) {
          await ref
              .read(credentialStoreProvider)
              .saveTracking(orderId: order.id, token: token);
        }
        if (mounted) context.go('/acompanhar/${Uri.encodeComponent(order.id)}');
      } else {
        setState(() => _notice = 'Aguardando as outras pessoas confirmarem.');
      }
    } catch (error) {
      _captureUnavailable(error);
      if (mounted) setState(() => _error = error);
      if (error is DioException && error.response?.statusCode == 409) {
        await _refreshAfterConflict();
      }
    } finally {
      _busy = false;
      if (mounted) setState(() {});
    }
  }

  Future<void> _leave() async {
    await _change(
      () => ref
          .read(tableRepositoryProvider)
          .leave(widget.sessionId, widget.participantToken),
    );
    if (_error != null || !mounted) return;
    await ref
        .read(credentialStoreProvider)
        .clearTableParticipation(widget.tableToken);
    if (mounted) context.go('/mesa/${Uri.encodeComponent(widget.tableToken)}');
  }

  String _message(Object error) => error is DioException
      ? ApiFailure.fromDio(error).message
      : 'Não foi possível atualizar a sessão. Tente novamente.';

  @override
  Widget build(BuildContext context) {
    final session = _session;
    final own = session?.participants
        .where((p) => p.id == widget.participantId)
        .firstOrNull;
    return Scaffold(
      appBar: AppBar(
        title: Text(session?.table.label ?? 'Pedido da mesa'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: _busy ? null : _refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: _loading && session == null
            ? const Center(child: CircularProgressIndicator())
            : session == null
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_message(_error ?? StateError('Falha'))),
                    FilledButton(
                      onPressed: _refresh,
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        Text(
                          'Pedido compartilhado',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        Text('Revisão ${session.revision}'),
                        if (session.completed) const Text('Pedido concluído'),
                        if (_error != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              _message(_error!),
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        if (_unavailableIds.isNotEmpty) ...[
                          const Text(
                            'Alguns produtos estão indisponíveis. Remova os itens sinalizados ou escolha outros no cardápio.',
                          ),
                          TextButton(
                            onPressed: () => context.go(
                              '/mesa/${Uri.encodeComponent(widget.tableToken)}',
                            ),
                            child: const Text('Voltar ao cardápio'),
                          ),
                        ],
                        if (_notice != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(_notice!),
                          ),
                        if (session.participants.isEmpty)
                          const Text('Ainda não há itens nesta mesa.'),
                        for (final participant in session.participants) ...[
                          const Divider(),
                          Text(
                            participant.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          if (participant.items.isEmpty)
                            const Text('Sem itens'),
                          for (final item in participant.items)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(item.name),
                              subtitle: Text(
                                _unavailableIds.contains(item.productId)
                                    ? 'Indisponível · remova este item'
                                    : '${item.quantity} × ${formatCents(item.unitPriceCents)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (participant.id == widget.participantId &&
                                      !session.completed) ...[
                                    IconButton(
                                      tooltip: 'Diminuir ${item.name}',
                                      onPressed: _busy
                                          ? null
                                          : () => item.quantity == 1
                                                ? _change(
                                                    () => ref
                                                        .read(
                                                          tableRepositoryProvider,
                                                        )
                                                        .removeItem(
                                                          widget.sessionId,
                                                          widget
                                                              .participantToken,
                                                          item.id,
                                                        ),
                                                  )
                                                : _change(
                                                    () => ref
                                                        .read(
                                                          tableRepositoryProvider,
                                                        )
                                                        .setItem(
                                                          widget.sessionId,
                                                          widget
                                                              .participantToken,
                                                          item.productId,
                                                          item.quantity - 1,
                                                        ),
                                                  ),
                                      icon: const Icon(Icons.remove),
                                    ),
                                    IconButton(
                                      tooltip: 'Aumentar ${item.name}',
                                      onPressed: _busy || item.quantity >= 99
                                          ? null
                                          : () => _change(
                                              () => ref
                                                  .read(tableRepositoryProvider)
                                                  .setItem(
                                                    widget.sessionId,
                                                    widget.participantToken,
                                                    item.productId,
                                                    item.quantity + 1,
                                                  ),
                                            ),
                                      icon: const Icon(Icons.add),
                                    ),
                                  ],
                                  Text(formatCents(item.lineTotalCents)),
                                ],
                              ),
                            ),
                        ],
                        const Divider(),
                        Text(
                          'Total: ${formatCents(session.totalCents)}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        if (own == null)
                          const Text('Você não participa mais desta sessão.'),
                        const SizedBox(height: 16),
                        OutlinedButton(
                          onPressed: _busy || session.completed ? null : _leave,
                          child: const Text('Sair da sessão'),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed:
                            _busy ||
                                session.completed ||
                                session.totalCents == 0 ||
                                own == null
                            ? null
                            : _confirm,
                        child: const Text('Confirmar pedido'),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
