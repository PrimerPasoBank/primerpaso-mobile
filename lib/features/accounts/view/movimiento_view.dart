import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// Detalle de movimiento. PENDIENTE: recibir el movimiento seleccionado;
/// el prototipo muestra siempre "Supermercado Fidalga".
class MovimientoView extends StatelessWidget {
  const MovimientoView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      child: Column(children: [
        TopBar(title: 'Detalle', onBack: () => context.go(Routes.cuenta)),
        const SizedBox(height: 20),
        Container(
          width: 64,
          height: 64,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: AppColors.surfaceAlt, borderRadius: BorderRadius.circular(22)),
          child: Text('S', style: AppText.display(26, color: AppColors.accent)),
        ),
        const SizedBox(height: 8),
        Text('Supermercado Fidalga', style: AppText.body(16, weight: FontWeight.w500)),
        const SizedBox(height: 8),
        Text('−\$42,80', style: AppText.display(40, spacing: -1)),
        const SizedBox(height: 8),
        const Pill('Completado',
            icon: Icons.check_rounded,
            bg: AppColors.accentSoft,
            fg: AppColors.accent,
            height: 28,
            bold: true),
        const SizedBox(height: 22),
        InfoTable([
          ('Fecha', infoText('Hoy, 13:24')),
          ('Categoría', const Pill('Comida y súper', icon: Icons.expand_more_rounded, height: 28)),
          ('Tarjeta', infoText('Física •••• 4821')),
          ('Lugar', infoText('Av. Arce, La Paz')),
          ('Bs cobrados', infoText('Bs 295,75 · 1 USD = 6,91')),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(
              child: _Accion('Dividir gasto', Icons.call_split_rounded,
                  onTap: () => context.go(Routes.cobrar))),
          SizedBox(width: 10),
          Expanded(child: _Accion('Adjuntar recibo', Icons.attach_file_rounded)),
        ]),
        const SizedBox(height: 14),
        TipCard(
          child: rich([
            ('Es tu 4.ª compra aquí este mes. Llevas ', false),
            (r'$168', true),
            (' en Fidalga.', false),
          ], size: 13),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => context.go(Routes.asistente),
          child: Text('Reportar un problema',
              style: AppText.body(14, color: AppColors.danger)),
        ),
      ]),
    );
  }
}

class _Accion extends StatelessWidget {
  const _Accion(this.label, this.icon, {this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
        height: 52,
        decoration: BoxDecoration(
            color: AppColors.surfaceAlt, borderRadius: BorderRadius.circular(16)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 16),
          const SizedBox(width: 6),
          Text(label, style: AppText.body(13)),
        ]),
      ));
}
