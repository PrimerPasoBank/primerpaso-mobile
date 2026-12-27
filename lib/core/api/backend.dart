import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;

class ErrorBackend implements Exception {
  const ErrorBackend(this.mensaje, [this.estado]);
  final String mensaje;
  final int? estado;
}

class Backend extends ChangeNotifier {
  Backend({http.Client? httpClient, String? url})
    : _http = httpClient ?? http.Client(),
      _url = url ?? _urlConfigurada;

  static String get _urlConfigurada {
    const url = String.fromEnvironment('BACKEND_URL');
    if (url.isNotEmpty || !kDebugMode) return url;
    final host = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? '10.0.2.2'
        : 'localhost';
    return 'http://$host:3100';
  }

  static const _googleWeb = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');
  static const _googleIos = String.fromEnvironment('GOOGLE_IOS_CLIENT_ID');
  static const _storage = FlutterSecureStorage();
  final http.Client _http;
  final String _url;
  String get _storageKey => 'primerpaso.sesion.$_url';
  Map<String, dynamic>? _sesion;
  Map<String, dynamic>? usuario;
  bool restaurando = true;
  Future<void>? _renovando;
  Future<void>? _iniciarGoogle;
  bool get googleDisponible =>
      !kIsWeb &&
      _googleWeb.isNotEmpty &&
      (defaultTargetPlatform == TargetPlatform.android ||
          (defaultTargetPlatform == TargetPlatform.iOS &&
              _googleIos.isNotEmpty));

  Future<void> restaurar() async {
    try {
      final guardada = await _storage.read(key: _storageKey);
      if (guardada != null) {
        _sesion = jsonDecode(guardada) as Map<String, dynamic>;
        usuario = await _leerUsuario(await _token());
      }
    } on ErrorBackend catch (error) {
      if (error.estado == 401 || error.estado == 403) await _borrarSesion();
    } on Exception {
      _sesion = null;
    } finally {
      restaurando = false;
      notifyListeners();
    }
  }

  Future<void> pedirCodigo(String email) async {
    await _pedir('/api/auth/code', cuerpo: {'email': email});
  }

  Future<void> ingresarConPassword(String email, String password) async {
    final datos = await _pedir(
      '/api/auth/login',
      cuerpo: {'email': email, 'password': password},
    );
    await _abrirSesion(datos);
  }

  Future<String> registrar(String nombre, String email, String password) async {
    final datos = await _pedir(
      '/api/auth/register',
      cuerpo: {'fullName': nombre, 'email': email, 'password': password},
    );
    return datos['email'] as String;
  }

  Future<void> verificarCodigo(String email, String codigo) async {
    final datos = await _pedir(
      '/api/auth/verify-email',
      cuerpo: {'email': email, 'code': codigo},
    );
    await _abrirSesion(datos);
  }

  Future<void> reenviarRegistro(String email) async {
    await _pedir(
      '/api/auth/verify-email',
      cuerpo: {'email': email, 'resend': true},
    );
  }

  Future<void> ingresarConGoogle() async {
    final google = GoogleSignIn.instance;
    await (_iniciarGoogle ??= google.initialize(
      serverClientId: _googleWeb,
      clientId: _googleIos.isEmpty ? null : _googleIos,
    ));
    final cuenta = await google.authenticate();
    final idToken = cuenta.authentication.idToken;
    if (idToken == null) {
      throw const ErrorBackend('Google no pudo comprobar tu identidad.');
    }
    final datos = await _pedir(
      '/api/auth/google',
      cuerpo: {'id_token': idToken},
    );
    await _abrirSesion(datos);
  }

  Future<void> _abrirSesion(Map<String, dynamic> datos) async {
    final sesion = datos['sesion'] as Map<String, dynamic>?;
    if (sesion == null) {
      throw const ErrorBackend('No pudimos abrir tu sesión. Intenta de nuevo.');
    }
    final perfil = await _leerUsuario(sesion['access_token'] as String);
    await _guardarSesion(sesion);
    usuario = perfil;
    notifyListeners();
  }

  Future<Map<String, dynamic>> _leerUsuario(String token) async {
    final datos = await _pedir('/api/auth/me', token: token);
    final perfil = datos['user'] as Map<String, dynamic>?;
    if (perfil == null) throw const ErrorBackend('Vuelve a ingresar.', 401);
    if (perfil['esStaff'] == true) {
      throw const ErrorBackend(
        'Usa el panel web para ingresar como parte del equipo.',
        403,
      );
    }
    return perfil;
  }

  Future<void> cerrarSesion() async {
    try {
      final token = await _token();
      await _pedir('/api/auth/logout', token: token, cuerpo: {});
    } finally {
      try {
        await _renovando;
      } on ErrorBackend {
        // La sesión local se borra también si falló la renovación en curso.
      }
      await _borrarSesion();
      notifyListeners();
    }
  }

  Future<void> _guardarSesion(Map<String, dynamic> sesion) async {
    await _storage.write(key: _storageKey, value: jsonEncode(sesion));
    _sesion = sesion;
  }

  Future<void> _borrarSesion() async {
    _sesion = null;
    usuario = null;
    await _storage.delete(key: _storageKey);
  }

  Future<String> _token() async {
    final sesion = _sesion;
    if (sesion == null) throw const ErrorBackend('Vuelve a ingresar.', 401);
    final vence = sesion['expires_at'] as num?;
    if (vence != null &&
        vence * 1000 <= DateTime.now().millisecondsSinceEpoch + 30000) {
      await _renovar(sesion);
    }
    final token = _sesion?['access_token'] as String?;
    if (token == null) throw const ErrorBackend('Vuelve a ingresar.', 401);
    return token;
  }

  Future<void> _renovar(Map<String, dynamic> anterior) async {
    if (!identical(_sesion, anterior)) return;
    final enCurso = _renovando ??= _renovarSesion(anterior);
    try {
      await enCurso;
    } finally {
      if (identical(_renovando, enCurso)) _renovando = null;
    }
  }

  Future<void> _renovarSesion(Map<String, dynamic> anterior) async {
    try {
      final datos = await _pedir(
        '/api/auth/refresh',
        cuerpo: {'refresh_token': anterior['refresh_token']},
      );
      await _guardarSesion(datos['sesion'] as Map<String, dynamic>);
    } on ErrorBackend catch (error) {
      if (error.estado == 401) {
        await _borrarSesion();
        notifyListeners();
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> consultar(String ruta) async {
    final token = await _token();
    final sesion = _sesion;
    try {
      return await _pedir(ruta, token: token);
    } on ErrorBackend catch (error) {
      if (error.estado != 401 || sesion == null) rethrow;
      await _renovar(sesion);
      return _pedir(ruta, token: await _token());
    }
  }

  Future<Map<String, dynamic>> _pedir(
    String ruta, {
    Map<String, dynamic>? cuerpo,
    String? token,
  }) async {
    final base = Uri.tryParse(_url);
    final local =
        base != null &&
        ['localhost', '127.0.0.1', '10.0.2.2'].contains(base.host);
    if (base == null ||
        base.host.isEmpty ||
        (base.scheme != 'https' &&
            !(kDebugMode && local && base.scheme == 'http'))) {
      throw const ErrorBackend(
        'Configura la dirección del servidor de PrimerPaso.',
      );
    }
    final pedido =
        http.Request(cuerpo == null ? 'GET' : 'POST', base.resolve(ruta))
          ..followRedirects = false
          ..headers['X-Cliente'] = 'app';
    if (token != null) pedido.headers['Authorization'] = 'Bearer $token';
    if (cuerpo != null) {
      pedido.headers['Content-Type'] = 'application/json';
      pedido.body = jsonEncode(cuerpo);
    }
    try {
      final respuesta = await _http
          .send(pedido)
          .then(http.Response.fromStream)
          .timeout(const Duration(seconds: 20));
      final datos = respuesta.bodyBytes.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(utf8.decode(respuesta.bodyBytes));
      if (respuesta.statusCode < 200 || respuesta.statusCode >= 300) {
        throw ErrorBackend(
          datos is Map && datos['error'] is String
              ? datos['error'] as String
              : 'El servidor no pudo completar el pedido.',
          respuesta.statusCode,
        );
      }
      if (datos is Map<String, dynamic>) return datos;
      throw const ErrorBackend('El servidor envió una respuesta inesperada.');
    } on FormatException {
      throw const ErrorBackend('El servidor envió una respuesta inesperada.');
    } on http.ClientException {
      throw const ErrorBackend('No se pudo conectar con PrimerPaso.');
    } on TimeoutException {
      throw const ErrorBackend(
        'El servidor tardó demasiado. Intenta de nuevo.',
      );
    }
  }

  @override
  void dispose() {
    _http.close();
    super.dispose();
  }
}
