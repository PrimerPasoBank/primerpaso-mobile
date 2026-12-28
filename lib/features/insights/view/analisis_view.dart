import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';

class AnalisisView extends StatelessWidget {
  const AnalisisView({super.key});

  // Datos de ejemplo (PENDIENTE: servicio de presupuestos).
  static const _cats = [
    ('Comida y súper', r'$520 / $600', 0.87, AppColors.orange),
    ('Restaurantes', r'$210 / $350', 0.60, AppColors.accent),
    ('Transporte', r'$96 / $200', 0.48, AppColors.mint),
    ('Ocio', r'$180 / $250', 0.72, AppColors.violet),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      nav: const AppBottomNav(current: Routes.analisis),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const TopBar(
            title: 'Análisis',
            trailing: Pill('Diciembre', icon: Icons.expand_more_rounded, outlined: true)),
        const SizedBox(height: 18),
        AppCard(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Gastado este mes',
                    style: AppText.body(13, color: AppColors.textMuted)),
                const SizedBox(height: 4),
                Text(r'$1.842', style: AppText.display(32, spacing: -0.5)),
              ]),
              Text(r'de $2.400', style: AppText.body(13, color: AppColors.textMuted)),
            ]),
            const SizedBox(height: 12),
            const ProgressBar(0.77, height: 10),
            const SizedBox(height: 12),
            Text.rich(TextSpan(children: [
              const TextSpan(text: 'Te quedan '),
              TextSpan(
                  text: r'$558',
                  style: AppText.body(13, weight: FontWeight.w700)),
              const TextSpan(text: ' para 11 días · '),
              TextSpan(text: 'vas bien', style: AppText.body(13, color: AppColors.accent)),
            ]), style: AppText.body(13, color: AppColors.textMuted)),
          ]),
        ),
        const SizedBox(height: 22),
        Text('Presupuestos', style: AppText.display(18)),
        const SizedBox(height: 8),
        for (final c in _cats) ...[
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(c.$1, style: AppText.body(14, weight: FontWeight.w500)),
            Text(c.$2, style: AppText.body(14, color: AppColors.textMuted)),
          ]),
          const SizedBox(height: 6),
          ProgressBar(c.$3, color: c.$4),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 6),
        TipCard(
          action: Pill('Revisar',
              bg: AppColors.violet,
              fg: AppColors.bg,
              height: 32,
              bold: true,
              onTap: () => context.go(Routes.asistente)),
          child: rich([
            ('Detectamos ', false),
            ('3 suscripciones', true),
            (' que no usas hace 60 días: ', false),
            (r'$38/mes', true),
            ('.', false),
          ], size: 13),
        ),
        const SizedBox(height: 22),
        SectionTitle('Metas',
            action: 'Inversiones', onAction: () => context.go(Routes.inversiones)),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _MetaCard('Viaje a Japón', r'$2.150', 0.54, '54% · meta \$4.000', AppColors.violet, () => context.go(Routes.meta))),
          const SizedBox(width: 10),
          Expanded(child: _MetaCard('Fondo de emergencia', r'$3.600', 0.80, '80% · meta \$4.500', AppColors.accent, () => context.go(Routes.meta))),
        ]),
      ]),
    );
  }
}

class _MetaCard extends StatelessWidget {
  const _MetaCard(this.nombre, this.monto, this.valor, this.pie, this.color, this.onTap);
  final String nombre, monto, pie;
  final double valor;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => AppCard(
        radius: 20,
        padding: const EdgeInsets.all(14),
        onTap: onTap,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(nombre, style: AppText.body(13, color: AppColors.textMuted)),
          const SizedBox(height: 8),
          Text(monto, style: AppText.display(20)),
          const SizedBox(height: 8),
          ProgressBar(valor, color: color, height: 6),
          const SizedBox(height: 8),
          Text(pie, style: AppText.body(12, color: AppColors.textMuted)),
        ]),
      );
}
