import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// Solicitud no aprobada. PENDIENTE: llega desde la evaluación del servicio
/// (el simulador no lo dispara). Los montos son datos de ejemplo del diseño.
class PrestamoRechazadoView extends StatelessWidget {
  const PrestamoRechazadoView({super.key});

  Widget _motivo(IconData i, String t, String d) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: AppCard(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            IconTile(i, size: 36, radius: 12),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t, style: AppText.body(14, weight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(d, style: AppText.body(12, color: AppColors.textMuted)),
              ]),
            ),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        PrimaryButton(
            label: r'Simular $2.500', onTap: () => context.go(Routes.prestamoSim)),
        const SizedBox(height: 10),
        PrimaryButton(
            label: 'Ver mi préstamo actual',
            kind: BtnKind.secondary,
            onTap: () => context.go(Routes.miPrestamo)),
      ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Tu solicitud', onBack: () => context.go(Routes.prestamoSim)),
        const SizedBox(height: 22),
        Center(
          child: Column(children: [
            const StatusIcon(Icons.info_outline_rounded,
                bg: AppColors.surfaceAlt, fg: AppColors.orange),
            const SizedBox(height: 18),
            Text('Hoy no podemos\nprestarte \$10.000',
                textAlign: TextAlign.center, style: AppText.display(26, height: 1.1)),
            const SizedBox(height: 10),
            rich([('Pero sí hasta ', false), (r'$2.500', true), (' con la misma tasa.', false)],
                size: 15, color: AppColors.textMuted),
          ]),
        ),
        const SizedBox(height: 24),
        Text('Por qué', style: AppText.display(18)),
        const SizedBox(height: 10),
        _motivo(Icons.percent_rounded, 'Tu cuota superaría el 35% de tu sueldo',
            r'Con $10.000 a 24 meses pagarías $482 al mes'),
        _motivo(Icons.account_balance_outlined, 'Tienes un préstamo activo',
            r'Te quedan 11 cuotas de $186,45'),
        TipCard(
          child: rich([
            ('Si terminas de pagar tu préstamo actual, podrías pedir hasta ', false),
            (r'$8.000', true),
            ('.', false),
          ], size: 13),
        ),
      ]),
    );
  }
}
