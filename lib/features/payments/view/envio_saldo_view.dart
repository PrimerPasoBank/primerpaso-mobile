import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// Validación de saldo insuficiente. PENDIENTE: mostrarla desde `EnviarView`
/// cuando el importe supere el saldo (hoy el importe no es editable).
class EnvioSaldoView extends StatelessWidget {
  const EnvioSaldoView({super.key});

  Widget _opcion(BuildContext c, IconData i, String t, String ruta) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          onTap: () => c.go(ruta),
          child: Row(children: [
            IconTile(i, size: 36, radius: 12),
            const SizedBox(width: 12),
            Expanded(child: Text(t, style: AppText.body(14, weight: FontWeight.w500))),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      bottom: const PrimaryButton(
          label: r'Enviar $9.000', kind: BtnKind.secondary, onTap: null),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Enviar dinero', onBack: () => context.go(Routes.enviar)),
        const SizedBox(height: 20),
        Row(children: [
          const Avatar('LR', size: 36, bg: AppColors.orange),
          const SizedBox(width: 10),
          Text('Para Lucía Rojas', style: AppText.body(14)),
        ]),
        const SizedBox(height: 22),
        Center(
          child: Column(children: [
            Text('Tú envías', style: AppText.body(13, color: AppColors.textMuted)),
            const SizedBox(height: 10),
            Text(r'$9.000',
                style: AppText.display(64, spacing: -2, height: 1, color: AppColors.danger)),
            const ErrorLine(r'Supera tu saldo disponible de $8.210'),
          ]),
        ),
        const SizedBox(height: 26),
        rich([('Te faltan ', false), (r'$790', true), ('. Puedes:', false)],
            size: 14, color: AppColors.textMuted),
        _opcion(context, Icons.add_rounded, r'Añadir $790 al instante', Routes.anadir),
        _opcion(context, Icons.swap_horiz_rounded, r'Usar tus €2.940 en euros', Routes.cambio),
        _opcion(context, Icons.send_outlined, r'Enviar solo $8.210', Routes.enviar),
      ]),
    );
  }
}
