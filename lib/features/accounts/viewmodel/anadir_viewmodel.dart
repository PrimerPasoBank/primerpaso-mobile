import 'package:flutter/foundation.dart';

class MetodoDeposito {
  const MetodoDeposito(this.nombre, this.detalle);
  final String nombre, detalle;
}

class AnadirViewModel extends ChangeNotifier {
  // PENDIENTE: el prototipo no permite elegir el monto ni cambia el método
  // al tocarlo. Aquí el método sí es seleccionable; el monto queda fijo.
  static const metodos = [
    MetodoDeposito('Transferencia bancaria', 'Gratis · llega en 1 día hábil'),
    MetodoDeposito('QR Simple', 'Gratis · al instante'),
    MetodoDeposito('Tarjeta de débito', '0,5% · al instante'),
    MetodoDeposito('Efectivo en agentes', 'Gratis · en 2.000 puntos del país'),
  ];
  final int monto = 500;
  int seleccionado = 1;

  String get textoBoton => 'Añadir \$$monto con ${_corto(metodos[seleccionado].nombre)}';

  String _corto(String n) => n == 'QR Simple' ? 'QR' : n.toLowerCase();

  void seleccionar(int i) {
    seleccionado = i;
    notifyListeners();
  }
}
