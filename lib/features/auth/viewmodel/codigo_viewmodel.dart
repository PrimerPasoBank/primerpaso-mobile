import 'package:flutter/foundation.dart';

/// Código de verificación de 6 dígitos. Sin validación contra servicio
/// (PENDIENTE), el prototipo no define error ni reenvío.
class CodigoViewModel extends ChangeNotifier {
  static const longitud = 6;
  final List<String> digitos = List.filled(longitud, '');

  void setDigito(int i, String v) {
    digitos[i] = v;
    notifyListeners();
  }

  bool get completo => digitos.every((d) => d.isNotEmpty);
}
