import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';

class CobrarView extends StatelessWidget {
  const CobrarView({super.key});

  // Datos de ejemplo (PENDIENTE: solicitudes reales y recordatorio).
  static const _solicitudes = [
    ('MV', 'Mateo te debe \$25,00', 'Entradas del cine · hace 2 días', 0xFF7CF5D3),
    ('CA', 'Camila te debe \$12,00', 'Taxi al aeropuerto · ayer', 0xFF8B7CFF),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      nav: const AppBottomNav(current: Routes.enviar),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Cobrar', onBack: () => context.go(Routes.home)),
        const SizedBox(height: 18),
        AppCard(
          color: AppColors.text,
          radius: 28,
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            // PENDIENTE: reemplazar por un QR real generado con el enlace de cobro.
            const Icon(Icons.qr_code_2_rounded, size: 200, color: AppColors.bg),
            const SizedBox(height: 12),
            Text('Ana Morales',
                style: AppText.body(16, weight: FontWeight.w700, color: AppColors.bg)),
            Text('primerpaso.me/anamorales',
                style: AppText.body(13, color: AppColors.qrText)),
          ]),
        ),
        const SizedBox(height: 14),
        const Row(children: [
          Expanded(child: _Boton('Monto', Icons.tag_rounded)),
          SizedBox(width: 8),
          Expanded(child: _Boton('Copiar', Icons.copy_rounded)),
          SizedBox(width: 8),
          Expanded(child: _Boton('Compartir', Icons.ios_share_rounded)),
        ]),
        const SizedBox(height: 22),
        Text('Solicitudes pendientes', style: AppText.display(18)),
        const SizedBox(height: 4),
        for (final s in _solicitudes)
          ListRow(
            minHeight: 60,
            leading: Avatar(s.$1, size: 40, bg: Color(s.$4)),
            title: s.$2,
            subtitle: s.$3,
            trailing: const Pill('Recordar', height: 32),
          ),
      ]),
    );
  }
}

class _Boton extends StatelessWidget {
  const _Boton(this.label, this.icon);
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        height: 48,
        decoration: BoxDecoration(
            color: AppColors.surfaceAlt, borderRadius: BorderRadius.circular(16)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 16),
          const SizedBox(width: 6),
          Text(label, style: AppText.body(13)),
        ]),
      );
}
