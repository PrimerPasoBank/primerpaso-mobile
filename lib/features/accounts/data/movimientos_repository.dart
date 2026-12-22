import '../model/movimiento.dart';

/// Contrato de datos de movimientos. PENDIENTE: implementación real.
abstract class MovimientosRepository {
  List<Movimiento> recientes();
  List<Movimiento> deCuenta();
}

/// Datos de ejemplo tomados del prototipo (no vienen de un servicio).
class MovimientosFake implements MovimientosRepository {
  static const _todos = [
    Movimiento(inicial: 'S', nombre: 'Supermercado Fidalga', detalle: 'Comida · Tarjeta 4821', monto: -42.80),
    Movimiento(inicial: 'U', nombre: 'Uber', detalle: 'Transporte', monto: -6.40),
    Movimiento(inicial: 'N', nombre: 'Nómina — Tech Andina', detalle: 'Ingreso', monto: 2350, dia: 'Ayer'),
    Movimiento(inicial: 'L', nombre: 'Lucía Rojas', detalle: 'Cena dividida', monto: 18.50, dia: 'Ayer'),
    Movimiento(inicial: 'C', nombre: 'Café Typica', detalle: 'Restaurantes', monto: -4.90, dia: 'Ayer'),
  ];

  @override
  List<Movimiento> recientes() => const [
        Movimiento(inicial: 'S', nombre: 'Supermercado Fidalga', detalle: 'Hoy · Comida', monto: -42.80),
        Movimiento(inicial: 'N', nombre: 'Nómina', detalle: 'Ayer · Ingreso', monto: 2350),
        Movimiento(inicial: 'L', nombre: 'Lucía Rojas', detalle: 'Ayer · Cena dividida', monto: 18.50),
      ];

  @override
  List<Movimiento> deCuenta() => _todos;
}
