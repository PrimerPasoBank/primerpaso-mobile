import 'package:flutter/foundation.dart';

class AjusteSwitch {
  AjusteSwitch(this.nombre, this.descripcion, this.activo);
  final String nombre, descripcion;
  bool activo;
}

class AjustesViewModel extends ChangeNotifier {
  // Estado inicial del prototipo. PENDIENTE: persistencia y servicio.
  final seguridad = [
    AjusteSwitch('Face ID', 'Para entrar y confirmar pagos', true),
    AjusteSwitch('Ocultar saldos', 'Muestra •••• hasta que toques', false),
    AjusteSwitch('Notificaciones', 'Pagos, alertas y consejos', true),
    AjusteSwitch('Bloqueo al salir', 'Pide PIN al volver a la app', true),
  ];

  void alternar(AjusteSwitch a, bool v) {
    a.activo = v;
    notifyListeners();
  }
}
