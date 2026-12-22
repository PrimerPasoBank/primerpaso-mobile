import 'package:flutter/foundation.dart';

class Contacto {
  const Contacto(this.iniciales, this.nombre, this.colorValue);
  final String iniciales, nombre;
  final int colorValue;
}

class EnviarViewModel extends ChangeNotifier {
  // Datos de ejemplo (PENDIENTE: contactos, saldo, tasa y titular verificado
  // desde servicio; importe editable y validaciones de saldo/límites).
  static const contactos = [
    Contacto('LR', 'Lucía', 0xFFFFB86B),
    Contacto('MV', 'Mateo', 0xFF7CF5D3),
    Contacto('CA', 'Camila', 0xFF8B7CFF),
    Contacto('JP', 'Jorge', 0xFFF2F4F7),
  ];
  int seleccionado = 0;
  final String importe = r'$150';
  final String recibe = 'Bs 1.036,50';

  void seleccionar(int i) {
    seleccionado = i;
    notifyListeners();
  }

  String get nombreSeleccionado => contactos[seleccionado].nombre;
  String get textoBoton => 'Enviar $importe a $nombreSeleccionado';
}
