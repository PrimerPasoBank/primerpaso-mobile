import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';

class PrestamosView extends StatelessWidget {
  const PrestamosView({super.key});

  @override
  Widget build(BuildContext context) {
    // PENDIENTE: "Adelanto de sueldo" y "Línea de crédito" no tienen flujo propio;
    // el prototipo los envía al simulador de préstamo personal.
    Widget opcion(IconData i, String t, String s, String ruta) => ListRow(
          minHeight: 60,
          chevron: true,
          onTap: () => context.go(ruta),
          leading: IconTile(i),
          title: t,
          subtitle: s,
        );
    return AppScreen(
      nav: const AppBottomNav(current: Routes.home),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Préstamos y créditos', onBack: () => context.go(Routes.home)),
        const SizedBox(height: 18),
        AppCard(
          color: AppColors.accent,
          radius: 24,
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Preaprobado para ti',
                style: AppText.body(13, weight: FontWeight.w600, color: AppColors.bg)),
            const SizedBox(height: 10),
            Text('Hasta \$10.000',
                style: AppText.display(34, spacing: -1, height: 1, color: AppColors.bg)),
            const SizedBox(height: 10),
            Text(
                'Respuesta en 1 minuto, sin papeleo ni garante. Tasa fija desde 14,5% anual.',
                style: AppText.body(13, height: 1.4, color: AppColors.accentMutedText)),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => context.go(Routes.prestamoSim),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                    color: AppColors.bg, borderRadius: BorderRadius.circular(20)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Simular mi préstamo',
                      style: AppText.body(14, weight: FontWeight.w600, color: AppColors.accent)),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.accent),
                ]),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 22),
        Text('Tu préstamo activo', style: AppText.display(18)),
        const SizedBox(height: 10),
        AppCard(
          onTap: () => context.go(Routes.miPrestamo),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Préstamo personal · \$3.000',
                  style: AppText.body(14, weight: FontWeight.w500)),
              Text('7 de 18 cuotas', style: AppText.body(12, color: AppColors.textMuted)),
            ]),
            const SizedBox(height: 10),
            const ProgressBar(0.39, color: AppColors.violet),
            const SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              rich([('Próxima: ', false), (r'$186,45', true), (' el 5 de enero', false)],
                  size: 13, color: AppColors.textMuted),
              Text('Ver plan',
                  style: AppText.body(13, weight: FontWeight.w600, color: AppColors.accent)),
            ]),
          ]),
        ),
        const SizedBox(height: 20),
        Text('Otras opciones', style: AppText.display(18)),
        opcion(Icons.bolt_rounded, 'Adelanto de sueldo',
            r'Hasta 50% de tu nómina · sin intereses, $2 fijo', Routes.prestamoSim),
        opcion(Icons.credit_card_outlined, 'Compras en cuotas',
            r'Divide compras de más de $100 en 3, 6 o 12 meses', Routes.tarjeta),
        opcion(Icons.stacked_line_chart_rounded, 'Línea de crédito',
            'Usa solo lo que necesites y paga solo por eso', Routes.prestamoSim),
        const SizedBox(height: 14),
        TipCard(
          child: rich([
            ('Si adelantas la cuota de enero hoy, ahorras ', false),
            (r'$4,20', true),
            (' en intereses.', false),
          ], size: 13),
        ),
      ]),
    );
  }
}
