import 'package:flutter/foundation.dart';

class MensajeChat {
  const MensajeChat(this.texto, {this.deUsuario = false, this.barras, this.opciones});
  final String texto;
  final bool deUsuario;
  final List<double>? barras;
  final List<String>? opciones;
}

class AsistenteViewModel extends ChangeNotifier {
  // Conversación de ejemplo del prototipo. PENDIENTE: servicio del asistente
  // (respuestas, "escribiendo", errores y voz). Enviar solo agrega el mensaje
  // del usuario; no se simulan respuestas.
  final List<MensajeChat> mensajes = [
    const MensajeChat('¿Cuánto gasté en Uber este mes?', deUsuario: true),
    const MensajeChat(
        r'Llevas $58,30 en 11 viajes, un 22% más que en noviembre. La mayoría fueron de noche, entre Sopocachi y Calacoto.',
        barras: [0.55, 0.70, 0.60, 1.0]),
    const MensajeChat('Ponme un límite de \$40 para enero', deUsuario: true),
    const MensajeChat(
        r'Listo. Te aviso al llegar a $30 y a $40. ¿Lo aplico también a otras apps de transporte?',
        opciones: ['Sí, a todas', 'Solo Uber']),
  ];
  final sugerencias = const ['¿Puedo pagar el viaje?', 'Resumen del mes'];

  void enviar(String texto) {
    final t = texto.trim();
    if (t.isEmpty) return;
    mensajes.add(MensajeChat(t, deUsuario: true));
    notifyListeners();
  }
}
