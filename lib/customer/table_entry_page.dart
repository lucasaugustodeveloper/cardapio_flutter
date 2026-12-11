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

  @override
  void initState() {
    super.initState();
    _table = _resolveTable();
  }

  Future<ResolvedTable> _resolveTable() =>
      ref.read(menuRepositoryProvider).resolveTable(widget.token);

  void _retry() {
    setState(() {
      _table = _resolveTable();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Cardápio')),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FutureBuilder<ResolvedTable>(
              future: _table,
              builder: (context, snapshot) {
                if (snapshot.hasError) return _error(snapshot.error);
                if (!snapshot.hasData) {
                  return const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Carregando mesa...'),
                    ],
                  );
                }
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.table_restaurant, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      snapshot.data!.label,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ),
  );

  Widget _error(Object? error) {
    final message = error is DioException
        ? ApiFailure.fromDio(error).message
        : error is ApiFailure
        ? error.message
        : 'Não foi possível carregar esta mesa. Verifique sua conexão.';
    final notFound = error is DioException && error.response?.statusCode == 404;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.error_outline, size: 48),
        const SizedBox(height: 12),
        Text(
          notFound ? 'Este link de mesa é inválido ou está inativo.' : message,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        FilledButton(onPressed: _retry, child: const Text('Tentar novamente')),
      ],
    );
  }
}
