import 'dart:math' as math;

/// Simulación de préstamo con cuota francesa (misma fórmula del prototipo).
/// La tasa final "depende de tu evaluación": PENDIENTE que el servicio la
/// devuelva; aquí se usa 14,5% anual fijo como en el prototipo.
class SimulacionPrestamo {
  const SimulacionPrestamo({required this.monto, required this.meses, this.tasaAnual = 0.145});

  final int monto;
  final int meses;
  final double tasaAnual;

  double get cuota {
    final r = tasaAnual / 12;
    return monto * r / (1 - math.pow(1 + r, -meses));
  }

  double get total => cuota * meses;
  double get intereses => total - monto;
}
