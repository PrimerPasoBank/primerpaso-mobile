import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/api/backend.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';

class RegistroView extends StatefulWidget {
  const RegistroView({super.key});

  @override
  State<RegistroView> createState() => _RegistroViewState();
}

class _RegistroViewState extends State<RegistroView> {
  String _nombre = '', _email = '', _password = '';
  String? _error;
  bool _acepta = false, _esperando = false;

  Future<void> _registrar() async {
    final backend = context.read<Backend>();
    setState(() {
      _esperando = true;
      _error = null;
    });
    try {
      final email = await backend.registrar(
        _nombre.trim(),
        _email.trim(),
        _password,
      );
      if (mounted) {
        context.go(Routes.codigo, extra: (email: email, registro: true));
      }
    } on ErrorBackend catch (error) {
      if (mounted) setState(() => _error = error.mensaje);
    } finally {
      if (mounted) setState(() => _esperando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final listo =
        _acepta &&
        _nombre.trim().length >= 3 &&
        _email.trim().isNotEmpty &&
        _password.length >= 8;
    return AppScreen(
      bottom: PrimaryButton(
        label: _esperando ? 'Un momento…' : 'Continuar',
        onTap: listo && !_esperando ? _registrar : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBar(
            title: 'Crear cuenta',
            onBack: () => context.go(Routes.bienvenida),
          ),
          const SizedBox(height: 18),
          Text(
            'Confirma tu correo para crear tu cuenta.',
            style: AppText.body(15, height: 1.5, color: AppColors.textMuted),
          ),
          const SizedBox(height: 22),
          AppTextField(
            label: 'Nombre completo',
            hint: 'Nombre y apellido',
            onChanged: (v) => setState(() => _nombre = v),
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Correo electrónico',
            hint: 'tu@correo.com',
            keyboardType: TextInputType.emailAddress,
            onChanged: (v) => setState(() => _email = v),
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Contraseña',
            hint: 'Al menos 8 caracteres',
            obscureText: true,
            onChanged: (v) => setState(() => _password = v),
          ),
          const SizedBox(height: 16),
          AppCheck(
            value: _acepta,
            onChanged: (v) => setState(() => _acepta = v),
            child: Text(
              'Acepto los términos y la política de privacidad.',
              style: AppText.body(13, height: 1.45, color: AppColors.textMuted),
            ),
          ),
          if (_error case final error?) ErrorLine(error),
        ],
      ),
    );
  }
}

/// Barra de 3 pasos con texto "Paso N de 3".
class StepBar extends StatelessWidget {
  const StepBar({super.key, required this.step});
  final int step;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          for (var i = 1; i <= 3; i++) ...[
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: i <= step ? AppColors.accent : AppColors.track,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (i < 3) const SizedBox(width: 6),
          ],
        ],
      ),
      const SizedBox(height: 8),
      Text(
        'Paso $step de 3',
        style: AppText.body(12, color: AppColors.textMuted),
      ),
    ],
  );
}
