import 'package:flutter_test/flutter_test.dart';
import 'package:primerpaso_mobile/features/auth/viewmodel/pin_viewmodel.dart';
import 'package:primerpaso_mobile/features/auth/viewmodel/registro_viewmodel.dart';

void main() {
  group('RegistroViewModel', () {
    test('valida nombre, correo y teléfono', () {
      final vm = RegistroViewModel()
        ..setNombre('Ana')
        ..setCorreo('ana@')
        ..setTelefono('12345678');
      expect(vm.valido, isFalse);
      expect(vm.errorNombre, isNotNull);
      expect(vm.errorCorreo, isNotNull);
      expect(vm.errorTelefono, isNotNull);

      vm
        ..setNombre('Ana Morales')
        ..setCorreo('ana@correo.com')
        ..setTelefono('71234567');
      expect(vm.valido, isTrue);
    });

    test('exige aceptar los términos tras intentar continuar', () {
      final vm = RegistroViewModel()..toggleTerminos(false);
      expect(vm.errorTerminos, isNull);
      vm.intentar();
      expect(vm.errorTerminos, isNotNull);
    });
  });

  group('PinViewModel', () {
    void teclear(PinViewModel vm, String d) {
      for (final c in d.split('')) {
        vm.agregar(int.parse(c));
      }
    }

    test('acepta el PIN de prueba', () {
      final vm = PinViewModel();
      teclear(vm, '1234');
      expect(vm.completo, isTrue);
      expect(vm.hayError, isFalse);
    });

    test('3 errores bloquean la cuenta', () {
      final vm = PinViewModel();
      teclear(vm, '0000');
      expect(vm.error, contains('2 intentos'));
      teclear(vm, '0000');
      expect(vm.error, contains('1 intento.'));
      teclear(vm, '0000');
      expect(vm.bloqueado, isTrue);
      teclear(vm, '1234');
      expect(vm.completo, isFalse);
    });
  });
}
