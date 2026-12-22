import 'package:flutter/foundation.dart';

import '../../../core/format/money.dart';

class MetodoDeposito {
  const MetodoDeposito(this.nombre, this.detalle);
  final String nombre, detalle;
}

class AnadirViewModel extends ChangeNotifier {
  // El monto se arma con los chips (+$50, +$100, +$500) y "Borrar".
  // Reglas del diseño: mínimo $10 y límite diario con QR de $5.000.
  static const metodos = [
    MetodoDeposito('Transferencia bancaria', 'Gratis · llega en 1 día hábil'),
    MetodoDeposito('QR Simple', 'Gratis · al instante'),
    MetodoDeposito('Tarjeta de débito', '0,5% · al instante'),
    MetodoDeposito('Efectivo en agentes', 'Gratis · en 2.000 puntos del país'),
  ];
  int monto = 500;
  int seleccionado = 1;

  String get textoBoton =>
      'Añadir ${formatWhole(monto)} con ${_corto(metodos[seleccionado].nombre)}';

  String? get error => monto < 10
      ? r'El mínimo es $10'
      : monto > 5000
          ? r'Tu límite diario con QR es $5.000'
          : null;
  bool get valido => error == null;

  void sumar(int v) {
    monto += v;
    notifyListeners();
  }

  void borrar() {
    monto = 0;
    notifyListeners();
  }

  String _corto(String n) => n == 'QR Simple' ? 'QR' : n.toLowerCase();

  void seleccionar(int i) {
    seleccionado = i;
    notifyListeners();
  }
}
