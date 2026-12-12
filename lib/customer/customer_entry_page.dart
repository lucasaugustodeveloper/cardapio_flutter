import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomerEntryPage extends StatefulWidget {
  const CustomerEntryPage({super.key});

  @override
  State<CustomerEntryPage> createState() => _CustomerEntryPageState();
}

class _CustomerEntryPageState extends State<CustomerEntryPage> {
  static const _background = Color(0xFFF8F5F1);
  static const _surface = Color(0xFFFFFFFF);
  static const _accent = Color(0xFFBD4529);
  static const _muted = Color(0xFF7C746D);
  static const _border = Color(0xFFE5DED5);
  static const _disabledButton = Color(0xFFEAE3D9);

  final _token = TextEditingController();
  final _name = TextEditingController();

  bool get _canContinue =>
      _token.text.trim().isNotEmpty &&
      _name.text.trim().isNotEmpty &&
      _name.text.trim().length <= 120;

  @override
  void dispose() {
    _token.dispose();
    _name.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_canContinue) return;
    context.go(
      Uri.parse('/mesa/${Uri.encodeComponent(_token.text.trim())}')
          .replace(queryParameters: {'nome': _name.text.trim()})
          .toString(),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _background,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 600;
          final horizontalPadding = wide ? 48.0 : 24.0;
          final topPadding = constraints.maxHeight >= 700 ? 0.0 : 24.0;
          final sectionGap = constraints.maxHeight >= 700 ? 44.0 : 32.0;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 900),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          topPadding,
                          horizontalPadding,
                          24,
                        ),
                        child: Column(
                          children: [
                            const _AccessBadge(
                              accent: _accent,
                              background: Color(0xFFFCE6DE),
                            ),
                            SizedBox(height: sectionGap),
                            _buildFormCard(context, wide: wide),
                            const SizedBox(height: 24),
                            const Text(
                              'Ao continuar, você passa a ver o cardápio e os pedidos desta mesa.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: _muted,
                                fontSize: 18,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      12,
                      horizontalPadding,
                      16,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: FilledButton(
                        onPressed: _canContinue ? _continue : null,
                        style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          disabledBackgroundColor: _disabledButton,
                          foregroundColor: Colors.white,
                          disabledForegroundColor: _muted,
                          shape: const StadiumBorder(),
                          textStyle: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Ver cardápio'),
                            SizedBox(width: 18),
                            Icon(Icons.arrow_forward, size: 26),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      16,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/login'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _accent,
                          side: const BorderSide(color: _accent),
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.admin_panel_settings_outlined),
                        label: const Text('Login administrativo'),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );

  Widget _buildFormCard(BuildContext context, {required bool wide}) =>
      Container(
        width: double.infinity,
        padding: EdgeInsets.all(wide ? 40 : 24),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: _border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informe seus dados',
              style: TextStyle(
                color: const Color(0xFF27221F),
                fontSize: wide ? 40 : 30,
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Digite o token da mesa e seu nome para acessar o cardápio e os pedidos.',
              style: TextStyle(
                color: _muted,
                fontSize: wide ? 22 : 18,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 28),
            _fieldLabel('Token da mesa'),
            const SizedBox(height: 12),
            _input(
              controller: _token,
              hint: 'Ex.: ABC123',
              icon: Icons.key_outlined,
              capitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 24),
            _fieldLabel('Seu nome'),
            const SizedBox(height: 12),
            _input(
              controller: _name,
              hint: 'Ex.: Ana',
              icon: Icons.person_outline,
              capitalization: TextCapitalization.words,
              maxLength: 120,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _continue(),
            ),
          ],
        ),
      );

  Widget _fieldLabel(String label) => RichText(
    text: TextSpan(
      style: const TextStyle(
        color: Color(0xFF29231F),
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      children: [
        TextSpan(text: label),
        const TextSpan(
          text: ' *',
          style: TextStyle(color: _accent),
        ),
      ],
    ),
  );

  Widget _input({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required TextCapitalization capitalization,
    int? maxLength,
    TextInputAction textInputAction = TextInputAction.next,
    ValueChanged<String>? onSubmitted,
  }) => TextField(
    controller: controller,
    maxLength: maxLength,
    textCapitalization: capitalization,
    textInputAction: textInputAction,
    onChanged: (_) => setState(() {}),
    onSubmitted: onSubmitted,
    style: const TextStyle(fontSize: 20, color: Color(0xFF29231F)),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFA29A92), fontSize: 20),
      prefixIcon: Icon(icon, color: _muted, size: 28),
      filled: true,
      fillColor: _background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: _border, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: _accent, width: 1.5),
      ),
    ),
  );
}

class _AccessBadge extends StatelessWidget {
  const _AccessBadge({required this.accent, required this.background});

  final Color accent;
  final Color background;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(40),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.table_restaurant_outlined, color: accent, size: 20),
        const SizedBox(width: 12),
        Text(
          'ACESSO PELA MESA',
          style: TextStyle(
            color: accent,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
