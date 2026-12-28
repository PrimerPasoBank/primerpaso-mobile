import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/api/backend.dart';
import '../../../core/routing/routes.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';

class IngresoView extends StatefulWidget {
  const IngresoView({super.key});

  @override
  State<IngresoView> createState() => _IngresoViewState();
}

class _IngresoViewState extends State<IngresoView> {
  String _email = '';
  String _password = '';
  String? _error;
  bool _usarPassword = false;
  bool _esperando = false;

  Future<void> _ingresar({bool google = false}) async {
    final backend = context.read<Backend>();
    final email = _email.trim();
    setState(() {
      _esperando = true;
      _error = null;
    });
    try {
      if (google) {
        await backend.ingresarConGoogle();
      } else if (_usarPassword) {
        await backend.ingresarConPassword(email, _password);
      } else {
        await backend.pedirCodigo(email);
        if (mounted) {
          context.go(Routes.codigo, extra: (email: email, registro: false));
        }
      }
    } on Exception catch (error) {
      if (mounted) {
        setState(
          () => _error = error is ErrorBackend
              ? error.mensaje
              : 'No pudimos completar el ingreso. Intenta de nuevo.',
        );
      }
    } finally {
      if (mounted) setState(() => _esperando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final google = context.read<Backend>().googleDisponible;
    return AppScreen(
      bottom: PrimaryButton(
        label: _esperando
            ? 'Un momento…'
            : (_usarPassword ? 'Entrar' : 'Enviar código'),
        onTap:
            _esperando ||
                _email.trim().isEmpty ||
                (_usarPassword && _password.isEmpty)
            ? null
            : _ingresar,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBar(
            title: 'Ingresar',
            onBack: () => context.go(Routes.bienvenida),
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Correo electrónico',
            keyboardType: TextInputType.emailAddress,
            onChanged: (email) => setState(() => _email = email),
          ),
          if (_usarPassword) ...[
            const SizedBox(height: 16),
            AppTextField(
              label: 'Contraseña',
              obscureText: true,
              onChanged: (password) => setState(() => _password = password),
            ),
          ],
          if (_error case final error?) ErrorLine(error),
          TextButton(
            onPressed: _esperando
                ? null
                : () => setState(() {
                    _usarPassword = !_usarPassword;
                    _password = '';
                    _error = null;
                  }),
            child: Text(
              _usarPassword ? 'Entrar con un código' : 'Entrar con contraseña',
            ),
          ),
          if (google) ...[
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'Continuar con Google',
              kind: BtnKind.secondary,
              onTap: _esperando ? null : () => _ingresar(google: true),
            ),
          ],
        ],
      ),
    );
  }
}
