import 'package:flutter/foundation.dart';

/// PIN de 4 dígitos con 3 intentos. El diseño define: PIN de prueba 1234,
/// otro PIN muestra error y 3 errores bloquean la cuenta.
/// PENDIENTE: verificar contra el PIN real guardado del usuario.
class PinViewModel extends ChangeNotifier {
  PinViewModel({bool Function(String pin)? verificar})
      : _verificar = verificar ?? ((p) => p == '1234'); // PIN de prueba

  static const longitud = 4;
  static const intentosMaximos = 3;

  final bool Function(String) _verificar;
  String _pin = '';
  int _intentos = intentosMaximos;
  String error = '';
  bool correcto = false;

  int get cantidad => correcto ? longitud : _pin.length;
  bool get completo => correcto;
  bool get bloqueado => _intentos == 0;
  bool get hayError => error.isNotEmpty;

  void agregar(int d) {
    if (correcto || bloqueado) return;
    final p = _pin + d.toString();
    if (p.length < longitud) {
      _pin = p;
      error = '';
    } else if (_verificar(p)) {
      _pin = p;
      correcto = true;
      error = '';
    } else {
      _intentos--;
      _pin = '';
      error = _intentos > 0
          ? 'PIN incorrecto. Te quedan $_intentos ${_intentos == 1 ? 'intento' : 'intentos'}.'
          : '';
    }
    notifyListeners();
  }

  void borrar() {
    if (_pin.isEmpty) return;
    _pin = _pin.substring(0, _pin.length - 1);
    notifyListeners();
  }
}
