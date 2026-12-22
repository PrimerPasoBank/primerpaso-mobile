import 'package:flutter/foundation.dart';

import '../model/simulacion.dart';

class SimuladorViewModel extends ChangeNotifier {
  static const montos = [1000, 2500, 5000, 8000, 10000];
  static const plazos = [6, 12, 24, 36];

  int _a = 2;
  int _t = 2;

  int get montoIndex => _a;
  int get plazoIndex => _t;

  SimulacionPrestamo get simulacion =>
      SimulacionPrestamo(monto: montos[_a], meses: plazos[_t]);

  void elegirMonto(int i) {
    _a = i;
    notifyListeners();
  }

  void elegirPlazo(int i) {
    _t = i;
    notifyListeners();
  }
}
