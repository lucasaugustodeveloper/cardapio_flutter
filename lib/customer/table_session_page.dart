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
  static const _background = Color(0xFFFAF6F2);
  static const _ink = Color(0xFF2D221E);
  static const _muted = Color(0xFF80746D);
  static const _accent = Color(0xFFC45639);
  static const _border = Color(0xFFECE2D8);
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

  Future<void> _editQuantity(SessionItem item) async {
    var quantity = item.quantity;
    final selected = await showDialog<int>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Editar ${item.name}'),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Diminuir quantidade',
                onPressed: quantity > 1
                    ? () => setDialogState(() => quantity--)
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('$quantity', style: const TextStyle(fontSize: 22)),
              ),
              IconButton(
                tooltip: 'Aumentar quantidade',
                onPressed: quantity < 99
                    ? () => setDialogState(() => quantity++)
                    : null,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: quantity == item.quantity
                  ? null
                  : () => Navigator.pop(context, quantity),
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
    if (selected == null || !mounted) return;
    await _change(
      () => ref
          .read(tableRepositoryProvider)
          .setItem(
            widget.sessionId,
            widget.participantToken,
            item.productId,
            selected,
          ),
    );
  }

  Widget _itemCard(SessionItem item, {required bool editable}) {
    final unavailable = _unavailableIds.contains(item.productId);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF9E8E1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.restaurant, color: _accent, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.quantity}× ${item.name}',
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (item.observation?.trim().isNotEmpty == true) ...[
                  const SizedBox(height: 6),
                  Text(
                    'Obs.: ${item.observation!.trim()}',
                    style: const TextStyle(color: _muted, fontSize: 15),
                  ),
                ],
                if (unavailable) ...[
                  const SizedBox(height: 6),
                  const Text(
                    'Indisponível · remova este item',
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 104,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatCents(item.lineTotalCents),
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (editable) ...[
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: 'Editar ${item.name}',
                        onPressed: _busy ? null : () => _editQuantity(item),
                        icon: const Icon(Icons.edit_outlined, color: _ink),
                      ),
                      IconButton(
                        tooltip: 'Remover ${item.name}',
                        onPressed: _busy
                            ? null
                            : () => _change(
                                () => ref
                                    .read(tableRepositoryProvider)
                                    .removeItem(
                                      widget.sessionId,
                                      widget.participantToken,
                                      item.id,
                                    ),
                              ),
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Color(0xFFC21C1C),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = _session;
    final own = session?.participants
        .where((p) => p.id == widget.participantId)
        .firstOrNull;
    final itemCount =
        session?.participants.fold<int>(
          0,
          (count, participant) =>
              count +
              participant.items.fold<int>(
                0,
                (sum, item) => sum + item.quantity,
              ),
        ) ??
        0;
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
                onPressed: () => context.pop(),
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
              'Meu pedido',
              style: TextStyle(
                color: _ink,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (session != null)
              Text(
                '${session.table.label} · ${own?.name ?? 'Participante'}',
                style: const TextStyle(color: _muted, fontSize: 16),
              ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Mais opções',
            enabled: !_busy,
            onSelected: (value) {
              if (value == 'refresh') _refresh();
              if (value == 'leave') _leave();
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'refresh', child: Text('Atualizar')),
              if (session != null && !session.completed && own != null)
                const PopupMenuItem(
                  value: 'leave',
                  child: Text('Sair da sessão'),
                ),
            ],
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
                    child: LayoutBuilder(
                      builder: (context, constraints) => ListView(
                        padding: EdgeInsets.symmetric(
                          horizontal: constraints.maxWidth >= 700 ? 32 : 20,
                          vertical: 24,
                        ),
                        children: [
                          Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 680),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (session.completed)
                                    const Padding(
                                      padding: EdgeInsets.only(bottom: 16),
                                      child: Text('Pedido concluído'),
                                    ),
                                  if (_error != null)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 16,
                                      ),
                                      child: Text(
                                        _message(_error!),
                                        style: const TextStyle(
                                          color: Colors.red,
                                        ),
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
                                      padding: const EdgeInsets.only(
                                        bottom: 16,
                                      ),
                                      child: Text(_notice!),
                                    ),
                                  if (own == null)
                                    const Text(
                                      'Você não participa mais desta sessão.',
                                    ),
                                  if (own?.items.isEmpty == true)
                                    const Padding(
                                      padding: EdgeInsets.only(bottom: 16),
                                      child: Text(
                                        'Você ainda não adicionou itens.',
                                      ),
                                    ),
                                  for (final item
                                      in own?.items ?? <SessionItem>[])
                                    _itemCard(
                                      item,
                                      editable: !session.completed,
                                    ),
                                  for (final participant
                                      in session.participants.where(
                                        (p) =>
                                            p.id != widget.participantId &&
                                            p.items.isNotEmpty,
                                      )) ...[
                                    const SizedBox(height: 12),
                                    Text(
                                      'Itens de ${participant.name}',
                                      style: const TextStyle(
                                        color: _ink,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    for (final item in participant.items)
                                      _itemCard(item, editable: false),
                                  ],
                                  const SizedBox(height: 16),
                                  const Text(
                                    'Alguma observação?',
                                    style: TextStyle(
                                      color: _ink,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  TextFormField(
                                    initialValue: own?.observation ?? '',
                                    readOnly: true,
                                    canRequestFocus: false,
                                    maxLines: 3,
                                    decoration: InputDecoration(
                                      hintText: 'Observações indisponíveis no momento',
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        borderSide: const BorderSide(
                                          color: _border,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(color: _border),
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                'Itens ($itemCount)',
                                                style: const TextStyle(
                                                  color: _muted,
                                                  fontSize: 17,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              formatCents(session.totalCents),
                                              style: const TextStyle(
                                                color: _muted,
                                                fontSize: 17,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          height: 24,
                                          color: _border,
                                        ),
                                        Row(
                                          children: [
                                            const Expanded(
                                              child: Text(
                                                'Total',
                                                style: TextStyle(
                                                  color: _ink,
                                                  fontSize: 22,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              formatCents(session.totalCents),
                                              style: const TextStyle(
                                                color: _ink,
                                                fontSize: 22,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    decoration: const BoxDecoration(
                      color: _background,
                      border: Border(top: BorderSide(color: _border)),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 680),
                        child: SizedBox(
                          width: double.infinity,
                          height: 58,
                          child: FilledButton.icon(
                            onPressed:
                                _busy ||
                                    session.completed ||
                                    session.totalCents == 0 ||
                                    own == null
                                ? null
                                : _confirm,
                            icon: const Icon(Icons.send),
                            label: const Text('Enviar para a cozinha'),
                            style: FilledButton.styleFrom(
                              backgroundColor: _accent,
                              foregroundColor: Colors.white,
                              textStyle: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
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
}
