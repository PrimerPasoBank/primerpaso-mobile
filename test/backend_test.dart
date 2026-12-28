import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:primerpaso_mobile/core/api/backend.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test(
    'verifica el código, comparte una sola renovación y usa el nuevo token',
    () async {
      var renovaciones = 0;
      final cliente = MockClient((req) async {
        expect(req.headers['x-cliente'], 'app');
        switch (req.url.path) {
          case '/api/auth/verify-email':
            expect(req.method, 'POST');
            expect(jsonDecode(req.body), {
              'email': 'ana@example.com',
              'code': '123456',
            });
            return http.Response(
              '{"sesion":{"access_token":"primero","refresh_token":"renovar"}}',
              200,
            );
          case '/api/auth/me':
            expect(req.headers['authorization'], 'Bearer primero');
            return http.Response(
              '{"user":{"email":"ana@example.com","esStaff":false}}',
              200,
            );
          case '/api/auth/refresh':
            renovaciones++;
            expect(jsonDecode(req.body), {'refresh_token': 'renovar'});
            return http.Response(
              '{"sesion":{"access_token":"nuevo","refresh_token":"rotado"}}',
              200,
            );
          case '/api/auth/logout':
            expect(req.headers['authorization'], 'Bearer nuevo');
            return http.Response('{"ok":true}', 200);
          default:
            if (req.headers['authorization'] == 'Bearer primero') {
              return http.Response(
                '{"error":"Sesión vencida"}',
                401,
                headers: {'content-type': 'application/json; charset=utf-8'},
              );
            }
            expect(req.headers['authorization'], 'Bearer nuevo');
            return http.Response('{"movimientos":[]}', 200);
        }
      });
      final backend = Backend(httpClient: cliente, url: 'https://example.com');
      addTearDown(backend.dispose);

      await backend.verificarCodigo('ana@example.com', '123456');
      expect(backend.usuario?['email'], 'ana@example.com');
      final respuestas = await Future.wait([
        backend.consultar('/api/cuenta/resumen'),
        backend.consultar('/api/movimientos'),
      ]);
      expect(renovaciones, 1);
      expect(respuestas, everyElement({'movimientos': []}));

      await backend.cerrarSesion();
      expect(backend.usuario, isNull);
      await expectLater(
        backend.consultar('/api/cuenta/resumen'),
        throwsA(isA<ErrorBackend>()),
      );
    },
  );
}
