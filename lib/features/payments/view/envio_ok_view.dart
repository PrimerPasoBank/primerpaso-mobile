import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// PENDIENTE: los datos vienen fijos del prototipo; deben recibirse del envío.
class EnvioOkView extends StatelessWidget {
  const EnvioOkView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      padTop: 110,
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        const PrimaryButton(
            label: 'Compartir comprobante', kind: BtnKind.secondary, icon: Icons.ios_share_rounded, onTap: null),
        const SizedBox(height: 10),
        PrimaryButton(label: 'Volver al inicio', onTap: () => context.go(Routes.home)),
      ]),
      child: Column(children: [
        const SuccessBadge(),
        const SizedBox(height: 24),
        Text('¡Enviado!', style: AppText.display(32)),
        const SizedBox(height: 14),
        Text.rich(
          TextSpan(children: [
            const TextSpan(text: 'Lucía recibió '),
            TextSpan(
                text: 'Bs 1.036,50',
                style: AppText.body(16, color: AppColors.text, height: 1.5)),
            const TextSpan(text: '\nen 3 segundos.'),
          ]),
          textAlign: TextAlign.center,
          style: AppText.body(16, height: 1.5, color: AppColors.textMuted),
        ),
        const SizedBox(height: 30),
        InfoTable([
          ('Para', infoText('Lucía Rojas')),
          ('Enviaste', infoText(r'$150,00')),
          ('Comisión', infoText(r'$0,00')),
          ('Concepto', infoText('Cena del viernes')),
          ('Referencia', infoText('NV-82K4-19QF')),
        ]),
      ]),
    );
  }
}
