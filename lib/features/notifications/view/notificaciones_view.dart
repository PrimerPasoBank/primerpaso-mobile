import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

class NotificacionesView extends StatelessWidget {
  const NotificacionesView({super.key});

  // Datos de ejemplo (PENDIENTE: servicio; estado leído/no leído y vacío).
  static const _hoy = [
    (Icons.arrow_downward_rounded, 'Recibiste \$18,50 de Lucía', 'Cena dividida · 10:40', AppColors.accentSoft, AppColors.accent, Routes.cuenta),
    (Icons.credit_card_outlined, 'Pago con tarjeta: \$42,80', 'Supermercado Fidalga · 13:24', AppColors.surfaceAlt, AppColors.text, Routes.movimiento),
  ];
  static const _ayer = [
    (Icons.flag_outlined, 'Tu meta “Viaje a Japón” pasó el 50%', 'Vas dos meses adelantada', AppColors.violetSoft, AppColors.violetText, Routes.meta),
    (Icons.swap_horiz_rounded, 'El euro llegó a tu tasa objetivo', '1 USD = 0,92 EUR · Toca para cambiar', AppColors.surfaceAlt, AppColors.text, Routes.cambio),
    (Icons.auto_awesome, 'Tu resumen semanal está listo', 'Gastaste \$214, un 9% menos', AppColors.violetSoft, AppColors.violetText, Routes.analisis),
  ];

  Widget _fila(BuildContext c, (IconData, String, String, Color, Color, String) n) =>
      ListRow(
        minHeight: 60,
        onTap: () => c.go(n.$6),
        leading: IconTile(n.$1, bg: n.$4, fg: n.$5),
        title: n.$2,
        subtitle: n.$3,
      );

  Widget _dia(String t, {double top = 0}) => Padding(
        padding: EdgeInsets.only(top: top),
        child: Text(t,
            style: AppText.body(12, weight: FontWeight.w600, color: AppColors.textMuted)),
      );

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(
            title: 'Notificaciones',
            onBack: () => context.go(Routes.home),
            trailing: const Pill('Leer todo', height: 32)),
        const SizedBox(height: 8),
        _dia('HOY'),
        const SizedBox(height: 10),
        AppCard(
          color: AppColors.dangerSoft,
          radius: 20,
          padding: const EdgeInsets.all(14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const IconTile(Icons.warning_amber_rounded,
                bg: AppColors.danger, fg: AppColors.bg, size: 36, radius: 12),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Nuevo inicio de sesión',
                    style: AppText.body(14, weight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text('iPhone 15 en Santa Cruz, hoy 09:12. ¿Fuiste tú?',
                    style: AppText.body(13, height: 1.4, color: AppColors.dangerText)),
                const SizedBox(height: 8),
                // PENDIENTE: la acción de "Fui yo" no está definida.
                Wrap(spacing: 8, runSpacing: 8, children: [
                  const Pill('Fui yo', bg: AppColors.text, fg: AppColors.bg, height: 32, bold: true),
                  Pill('No fui yo, bloquear',
                      bg: AppColors.danger,
                      fg: AppColors.bg,
                      height: 32,
                      bold: true,
                      onTap: () => context.go(Routes.pinBloqueado)),
                ]),
              ]),
            ),
          ]),
        ),
        for (final n in _hoy) _fila(context, n),
        _dia('AYER', top: 18),
        for (final n in _ayer) _fila(context, n),
      ]),
    );
  }
}
