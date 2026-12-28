import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/api/backend.dart';
import '../../../core/routing/routes.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';

class CodigoView extends StatefulWidget {
  const CodigoView({super.key, required this.email, required this.registro});
  final String email;
  final bool registro;

  @override
  State<CodigoView> createState() => _CodigoViewState();
}

class _CodigoViewState extends State<CodigoView> {
  String _codigo = '';
  String? _mensaje;
  bool _esperando = false, _error = false;

  Future<void> _enviar({bool reenviar = false}) async {
    final backend = context.read<Backend>();
    setState(() {
      _esperando = true;
      _mensaje = null;
    });
    try {
      if (!reenviar) {
        await backend.verificarCodigo(widget.email, _codigo.trim());
      } else {
        if (widget.registro) {
          await backend.reenviarRegistro(widget.email);
        } else {
          await backend.pedirCodigo(widget.email);
        }
        if (mounted) {
          setState(() {
            _error = false;
            _mensaje = 'Enviamos un código nuevo.';
          });
        }
      }
    } on ErrorBackend catch (error) {
      if (mounted) {
        setState(() {
          _error = true;
          _mensaje = error.mensaje;
        });
      }
    } finally {
      if (mounted) setState(() => _esperando = false);
    }
  }

  @override
  Widget build(BuildContext context) => AppScreen(
    bottom: PrimaryButton(
      label: _esperando ? 'Un momento…' : 'Verificar y entrar',
      onTap: !_esperando && RegExp(r'^\d{6,8}$').hasMatch(_codigo.trim())
          ? _enviar
          : null,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TopBar(
          title: 'Verificación',
          onBack: () =>
              context.go(widget.registro ? Routes.registro : Routes.ingreso),
        ),
        const SizedBox(height: 20),
        Text('Revisa el código que enviamos a ${widget.email}.'),
        const SizedBox(height: 16),
        AppTextField(
          label: 'Código',
          keyboardType: TextInputType.number,
          onChanged: (valor) => setState(() => _codigo = valor),
        ),
        if (_mensaje case final mensaje?)
          _error ? ErrorLine(mensaje) : Text(mensaje),
        TextButton(
          onPressed: _esperando ? null : () => _enviar(reenviar: true),
          child: const Text('Reenviar código'),
        ),
      ],
    ),
  );
}
