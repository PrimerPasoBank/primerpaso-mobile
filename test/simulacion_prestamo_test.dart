import 'package:flutter_test/flutter_test.dart';
import 'package:primerpaso_mobile/features/loans/model/simulacion.dart';

void main() {
  test('cuota de \$5.000 a 24 meses al 14,5% anual', () {
    const s = SimulacionPrestamo(monto: 5000, meses: 24);
    expect(s.cuota, closeTo(241.3, 0.1));
    expect(s.total, closeTo(s.cuota * 24, 1e-9));
    expect(s.intereses, closeTo(s.total - 5000, 1e-9));
  });
}
