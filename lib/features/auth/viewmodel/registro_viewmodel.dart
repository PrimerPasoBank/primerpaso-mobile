import 'package:flutter/foundation.dart';

/// Paso 1 del registro con validación en vivo (reglas del diseño):
/// nombre y apellido, correo con @ y dominio, teléfono de 8 dígitos que
/// empieza con 6 o 7, y términos aceptados.
class RegistroViewModel extends ChangeNotifier {
  String nombre = '';
  String correo = '';
  String telefono = '';
  bool aceptaTerminos = true;
  bool _intentado = false;

  bool get nombreOk => nombre.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).length >= 2;
  bool get correoOk => RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(correo.trim());
  bool get telefonoOk => RegExp(r'^[67]\d{7}$').hasMatch(telefono.replaceAll(RegExp(r'\s'), ''));
  bool get valido => nombreOk && correoOk && telefonoOk && aceptaTerminos;

  bool _mal(String v, bool ok) => (_intentado || v.isNotEmpty) && !ok;
  String? get errorNombre =>
      _mal(nombre, nombreOk) ? 'Escribe tu nombre y apellido' : null;
  String? get errorCorreo =>
      _mal(correo, correoOk) ? 'Revisa el correo, falta algo como @ o .com' : null;
  String? get errorTelefono =>
      _mal(telefono, telefonoOk) ? 'Debe tener 8 dígitos y empezar con 6 o 7' : null;
  String? get errorTerminos =>
      _intentado && !aceptaTerminos ? 'Necesitas aceptar los términos para seguir' : null;

  void setNombre(String v) => _set(() => nombre = v);
  void setCorreo(String v) => _set(() => correo = v);
  void setTelefono(String v) => _set(() => telefono = v);
  void toggleTerminos(bool v) => _set(() => aceptaTerminos = v);

  /// Se llama al tocar "Continuar" con datos inválidos: muestra todos los errores.
  void intentar() => _set(() => _intentado = true);

  void _set(VoidCallback f) {
    f();
    notifyListeners();
  }
}
