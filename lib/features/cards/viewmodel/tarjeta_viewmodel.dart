import 'package:flutter/foundation.dart';

class OpcionSeguridad {
  OpcionSeguridad(this.id, this.nombre, this.descripcion, this.activa);
  final String id, nombre, descripcion;
  bool activa;
}

class TarjetaViewModel extends ChangeNotifier {
  // Datos de ejemplo (PENDIENTE: tarjeta, límite y opciones desde servicio).
  // El texto de "Retiros en cajero" dice "Desactivado" aunque se active: está
  // marcado como PENDIENTE en la especificación.
  final opciones = [
    OpcionSeguridad('online', 'Compras online', r'Pide confirmación en compras de más de $200', true),
    OpcionSeguridad('atm', 'Retiros en cajero', 'Desactivado: actívalo solo cuando lo necesites', false),
    OpcionSeguridad('contactless', 'Pago sin contacto', 'Con el móvil y la tarjeta física', true),
    OpcionSeguridad('travel', 'Modo viaje', 'Bloquea pagos fuera del país donde estás', true),
  ];

  void alternar(OpcionSeguridad o, bool v) {
    o.activa = v;
    notifyListeners();
  }
}
