/// Formato del prototipo: miles con "." y decimales con ",".
String _group(int n) =>
    n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.');

String formatMoney(double v, {String symbol = r'$', bool sign = false}) {
  final neg = v < 0;
  final cents = (v.abs() * 100).round();
  final s = '$symbol${_group(cents ~/ 100)},${(cents % 100).toString().padLeft(2, '0')}';
  if (neg) return '−$s';
  return sign ? '+$s' : s;
}

/// Entero con separador de miles, por ejemplo `$10.000`.
String formatWhole(int v, {String symbol = r'$'}) => '$symbol${_group(v)}';
