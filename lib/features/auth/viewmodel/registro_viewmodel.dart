import 'package:flutter/foundation.dart';

/// Estado del paso 1 del registro. Las validaciones están PENDIENTES
/// (el prototipo navega sin validar).
class RegistroViewModel extends ChangeNotifier {
  bool aceptaTerminos = true;

  void toggleTerminos(bool v) {
    aceptaTerminos = v;
    notifyListeners();
  }
}
