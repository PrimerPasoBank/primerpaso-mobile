import 'package:flutter/foundation.dart';

class CambioViewModel extends ChangeNotifier {
  // Datos de ejemplo del prototipo (PENDIENTE: tasa y saldos reales,
  // importe editable y cuenta atrás de la tasa fija).
  final String desdeMoneda = 'USD';
  final String aMoneda = 'EUR';
  final String desdeSaldo = r'$8.210';
  final String aSaldo = '€2.940';
  final String desde = '−500,00';
  final String a = '+460,20';
  final String tasa = '0,9204 EUR';
  bool cambioAutomatico = false;

  void setAutomatico(bool v) {
    cambioAutomatico = v;
    notifyListeners();
  }
}
