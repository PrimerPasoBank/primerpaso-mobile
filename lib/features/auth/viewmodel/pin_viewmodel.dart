import 'package:flutter/foundation.dart';

/// PIN de 4 dígitos. El prototipo no compara con un PIN guardado
/// (PENDIENTE: verificación, error y bloqueo por intentos).
class PinViewModel extends ChangeNotifier {
  static const longitud = 4;
  final List<int> _digitos = [];

  int get cantidad => _digitos.length;
  bool get completo => _digitos.length == longitud;

  void agregar(int d) {
    if (_digitos.length < longitud) {
      _digitos.add(d);
      notifyListeners();
    }
  }

  void borrar() {
    if (_digitos.isNotEmpty) {
      _digitos.removeLast();
      notifyListeners();
    }
  }
}
