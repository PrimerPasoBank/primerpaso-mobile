import 'package:flutter/foundation.dart';

class AhorroAutomatico {
  AhorroAutomatico(this.nombre, this.descripcion, this.activo);
  final String nombre, descripcion;
  bool activo;
}

class MetaViewModel extends ChangeNotifier {
  // Datos de ejemplo (PENDIENTE: meta seleccionada y progreso desde servicio;
  // el prototipo abre siempre "Viaje a Japón").
  final String nombre = 'Viaje a Japón';
  final double progreso = 0.54;
  final reglas = [
    AhorroAutomatico('Redondeo de compras', 'Cada compra se redondea al dólar siguiente', true),
    AhorroAutomatico(r'$50 cada lunes', 'Desde tu cuenta en dólares', true),
    AhorroAutomatico('10% de cada nómina', 'Se aparta apenas llega tu sueldo', false),
  ];

  void alternar(AhorroAutomatico r, bool v) {
    r.activo = v;
    notifyListeners();
  }
}
