import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import 'registro_view.dart';

/// Código de verificación incorrecto. PENDIENTE: mostrarlo desde `CodigoView`
/// al validar con el servicio; "Recibir una llamada" no tiene destino.
class CodigoErrorView extends StatelessWidget {
  const CodigoErrorView({super.key});

  static const _digitos = ['4', '8', '2', '1', '9', '0'];

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      bottom: PrimaryButton(
          label: 'Volver a intentar', onTap: () => context.go(Routes.codigo)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Verificación', onBack: () => context.go(Routes.registro)),
        const SizedBox(height: 16),
        const StepBar(step: 2),
        const SizedBox(height: 22),
        Text('Revisa tu teléfono', style: AppText.display(24)),
        const SizedBox(height: 8),
        Text('Enviamos un código de 6 dígitos a tu número terminado en 482.',
            style: AppText.body(15, height: 1.5, color: AppColors.textMuted)),
        const SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          for (var i = 0; i < _digitos.length; i++)
            Semantics(
              label: 'Dígito ${i + 1}, incorrecto',
              child: Container(
                width: 48,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.danger, width: 2),
                ),
                child: Text(_digitos[i], style: AppText.body(24)),
              ),
            ),
        ]),
        const ErrorLine('Código incorrecto. Te quedan 2 intentos.'),
        const SizedBox(height: 20),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(children: [
            _Accion('Reenviar código por SMS', 'Reenviar', () => context.go(Routes.codigo)),
            const Divider(height: 1, color: AppColors.divider),
            const _Accion('Recibir una llamada', 'Llamarme', null),
          ]),
        ),
      ]),
    );
  }
}

class _Accion extends StatelessWidget {
  const _Accion(this.titulo, this.accion, this.onTap);
  final String titulo, accion;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: 54,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(titulo, style: AppText.body(14)),
            Text(accion,
                style: AppText.body(13, weight: FontWeight.w600, color: AppColors.accent)),
          ]),
        ),
      );
}
