String formatCents(int? cents) {
  if (cents == null) return 'Valor indisponível';
  final whole = (cents ~/ 100).toString().replaceAllMapped(
    RegExp(r'(?<=\d)(?=(\d{3})+$)'),
    (_) => '.',
  );
  return 'R\$ $whole,${(cents.abs() % 100).toString().padLeft(2, '0')}';
}

int priceCents(num price) => (price * 100).round();
