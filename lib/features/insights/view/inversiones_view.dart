import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/widgets.dart';

class InversionesView extends StatelessWidget {
  const InversionesView({super.key});

  static const _serie = [
    Offset(0, 86), Offset(17.4, 78.8), Offset(34.8, 82.4), Offset(52.2, 71.5),
    Offset(69.6, 75.1), Offset(87, 64.3), Offset(104.4, 67.9), Offset(121.8, 57),
    Offset(139.2, 60.7), Offset(156.6, 49.8), Offset(174, 53.4), Offset(191.4, 42.6),
    Offset(208.8, 46.2), Offset(226.2, 31.7), Offset(243.6, 39), Offset(261, 24.5),
    Offset(278.4, 28.1), Offset(295.8, 17.2), Offset(313.2, 20.9), Offset(330.6, 10),
  ];

  // Datos de ejemplo (PENDIENTE: servicio de inversiones).
  static const _activos = [
    ('S&P', 'ETF S&P 500', 'Acciones de EE.UU.', r'$620,10', '+9,1%', AppColors.accent, true),
    ('B', 'Bonos del Tesoro', 'Renta fija · 4,6% anual', r'$400,00', '+2,3%', AppColors.mint, true),
    ('Au', 'Oro', 'Materias primas', r'$145,20', '+5,8%', AppColors.orange, true),
    ('₿', 'Bitcoin', 'Cripto · alto riesgo', r'$75,00', '−3,4%', AppColors.violet, false),
  ];
  static const _rangos = ['1S', '1M', '6M', '1A', 'Todo'];

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      nav: const AppBottomNav(current: Routes.analisis),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const TopBar(
            title: 'Inversiones',
            trailing: CircleIconButton(
                icon: Icons.add_rounded,
                onTap: null,
                label: 'Invertir',
                bg: AppColors.accent,
                fg: AppColors.bg)),
        const SizedBox(height: 18),
        Text('Valor de tu cartera', style: AppText.body(14, color: AppColors.textMuted)),
        const SizedBox(height: 4),
        Text(r'$1.240,30', style: AppText.display(40, spacing: -1)),
        const SizedBox(height: 4),
        Text(r'▲ $79,40 (6,8%) en el año',
            style: AppText.body(13, weight: FontWeight.w600, color: AppColors.accent)),
        const SizedBox(height: 14),
        const LineChart(puntos: _serie, vbW: 332, vbH: 90, altura: 90),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          for (final r in _rangos)
            Pill(r, selected: r == '1A', bg: Colors.transparent, fg: AppColors.textMuted, height: 32, bold: true),
        ]),
        const SizedBox(height: 18),
        Text('Tus activos', style: AppText.display(18)),
        for (final a in _activos)
          ListRow(
            leading: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: AppColors.surfaceAlt, borderRadius: BorderRadius.circular(14)),
              child: Text(a.$1,
                  style: AppText.body(12, weight: FontWeight.w600, color: a.$6)),
            ),
            title: a.$2,
            subtitle: a.$3,
            trailing: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(a.$4, style: AppText.body(14, weight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(a.$5,
                  style: AppText.body(12,
                      color: a.$7 ? AppColors.accent : AppColors.danger)),
            ]),
          ),
        const SizedBox(height: 10),
        Text(
            'Invertir conlleva riesgo: el valor puede subir o bajar. Rentabilidades pasadas no garantizan resultados futuros.',
            style: AppText.body(11, height: 1.4, color: AppColors.textMuted)),
      ]),
    );
  }
}
