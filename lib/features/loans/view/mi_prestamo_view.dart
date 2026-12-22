import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';

class MiPrestamoView extends StatefulWidget {
  const MiPrestamoView({super.key});
  @override
  State<MiPrestamoView> createState() => _MiPrestamoViewState();
}

class _MiPrestamoViewState extends State<MiPrestamoView> {
  bool _debitoAuto = true;

  // Datos de ejemplo del prototipo. PENDIENTE: servicio de préstamos y aclarar
  // incoherencias de orden y montos (ver especificación 3.25).
  static const _cuotas = [
    ('5 ene 2027', 'Cuota 8 · próxima', r'$186,45', 'proxima'),
    ('5 feb 2027', 'Cuota 9', r'$186,45', 'futura'),
    ('5 dic 2026', 'Cuota 7 · pagada', r'$186,45', 'pagada'),
    ('5 nov 2026', 'Cuota 6 · pagada', r'$186,45', 'pagada'),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      nav: const AppBottomNav(current: Routes.home),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Préstamo personal', onBack: () => context.go(Routes.prestamos)),
        const SizedBox(height: 18),
        Text('Te falta pagar', style: AppText.body(13, color: AppColors.textMuted)),
        const SizedBox(height: 4),
        Text(r'$1.909,72', style: AppText.display(40, spacing: -1)),
        const SizedBox(height: 4),
        Text(r'de $3.000 · 11 cuotas restantes · 14,5% fija',
            style: AppText.body(13, color: AppColors.textMuted)),
        const SizedBox(height: 12),
        const ProgressBar(0.39, color: AppColors.violet, height: 10),
        const SizedBox(height: 16),
        const Row(children: [
          Expanded(child: _Boton('Pagar cuota', primary: true)),
          SizedBox(width: 10),
          Expanded(child: _Boton('Adelantar pago')),
        ]),
        const SizedBox(height: 8),
        SwitchRow(
          title: 'Débito automático',
          description: 'Cada día 5 desde tu cuenta en dólares',
          value: _debitoAuto,
          onChanged: (v) => setState(() => _debitoAuto = v),
        ),
        const SizedBox(height: 16),
        Text('Cuotas', style: AppText.display(18)),
        for (final c in _cuotas)
          ListRow(
            minHeight: 54,
            leading: IconTile(
              c.$4 == 'pagada' ? Icons.check_rounded : Icons.schedule_rounded,
              size: 36,
              radius: 12,
              bg: c.$4 == 'proxima'
                  ? AppColors.accent
                  : c.$4 == 'pagada'
                      ? AppColors.accentSoft
                      : AppColors.surfaceAlt,
              fg: c.$4 == 'proxima'
                  ? AppColors.bg
                  : c.$4 == 'pagada'
                      ? AppColors.accent
                      : AppColors.textMuted,
            ),
            title: c.$1,
            subtitle: c.$2,
            trailing: Text(c.$3,
                style: AppText.body(14,
                    weight: c.$4 == 'proxima' ? FontWeight.w600 : FontWeight.w400,
                    color: c.$4 == 'pagada' ? AppColors.textMuted : AppColors.text)),
          ),
        const SizedBox(height: 14),
        TipCard(
          child: rich([
            ('Si lo pagas todo hoy ahorras ', false),
            (r'$141,23', true),
            (' en intereses. Sin penalidad.', false),
          ], size: 13),
        ),
      ]),
    );
  }
}

class _Boton extends StatelessWidget {
  const _Boton(this.label, {this.primary = false});
  final String label;
  final bool primary;

  @override
  Widget build(BuildContext context) => Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: primary ? AppColors.accent : AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(16)),
        child: Text(label,
            style: AppText.body(14,
                weight: FontWeight.w600, color: primary ? AppColors.bg : AppColors.text)),
      );
}
