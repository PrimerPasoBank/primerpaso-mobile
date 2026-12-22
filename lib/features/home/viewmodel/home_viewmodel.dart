import 'package:flutter/foundation.dart';

import '../../accounts/data/movimientos_repository.dart';
import '../../accounts/model/movimiento.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._repo);
  final MovimientosRepository _repo;

  // Datos de ejemplo (PENDIENTE: servicio de cuentas).
  final String patrimonioEnteros = r'$12.480';
  final String patrimonioDecimales = ',50';
  final String variacion = '▲ 2,4% este mes';
  final String resumen = '3 cuentas · 2 metas';
  final List<String> monedas = ['Todo', 'USD', 'EUR', 'BOB'];

  List<Movimiento> get movimientos => _repo.recientes();

  bool sugerenciaVisible = true;
  void descartarSugerencia() {
    sugerenciaVisible = false;
    notifyListeners();
  }
}
