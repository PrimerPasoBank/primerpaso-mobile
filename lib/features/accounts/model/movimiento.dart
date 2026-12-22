class Movimiento {
  const Movimiento({
    required this.inicial,
    required this.nombre,
    required this.detalle,
    required this.monto,
    this.dia = 'Hoy',
  });
  final String inicial, nombre, detalle, dia;
  final double monto;
  bool get esIngreso => monto > 0;
}
