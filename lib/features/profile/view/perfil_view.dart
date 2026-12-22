import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';

class PerfilView extends StatelessWidget {
  const PerfilView({super.key});

  @override
  Widget build(BuildContext context) {
    Widget fila(IconData i, String t, String s, String? ruta) => ListRow(
          minHeight: 60,
          chevron: true,
          onTap: ruta == null ? null : () => context.go(ruta),
          leading: IconTile(i),
          title: t,
          subtitle: s,
        );
    return AppScreen(
      nav: const AppBottomNav(current: Routes.perfil),
      child: Column(children: [
        const SizedBox(height: 16),
        const Avatar('AM', size: 84),
        const SizedBox(height: 12),
        Text('Ana Morales', style: AppText.display(24)),
        const SizedBox(height: 8),
        Text('@anamorales · cliente desde 2025',
            style: AppText.body(13, color: AppColors.textMuted)),
        const SizedBox(height: 8),
        const Pill('Plan PrimerPaso Plus',
            bg: AppColors.accentSoft, fg: AppColors.accent, height: 28, bold: true),
        const SizedBox(height: 18),
        AppCard(
          color: AppColors.accent,
          radius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(children: [
            const IconTile(Icons.card_giftcard_rounded, bg: AppColors.bg, fg: AppColors.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Invita y ganen \$10 cada uno',
                    style: AppText.body(14, weight: FontWeight.w700, color: AppColors.bg)),
                const SizedBox(height: 2),
                Text('Cuando tu amigo haga su primer pago',
                    style: AppText.body(12, color: AppColors.accentMutedText)),
              ]),
            ),
            const Pill('Invitar', bg: AppColors.bg, fg: AppColors.accent, bold: true),
          ]),
        ),
        const SizedBox(height: 8),
        // PENDIENTE: destinos de Datos personales y Extractos y certificados.
        fila(Icons.person_outline_rounded, 'Datos personales', 'Nombre, dirección, documentos', null),
        fila(Icons.account_balance_outlined, 'Préstamos y créditos', 'Tu préstamo, cuotas y ofertas', Routes.prestamos),
        fila(Icons.description_outlined, 'Extractos y certificados', 'Descarga en PDF cuando quieras', null),
        fila(Icons.settings_outlined, 'Ajustes', 'Idioma, moneda, notificaciones', Routes.ajustes),
        // PENDIENTE: "Ayuda" promete personas reales pero enlaza al asistente.
        fila(Icons.help_outline_rounded, 'Ayuda', 'Chat 24/7 con personas reales', Routes.asistente),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: () => context.go(Routes.pin),
          child: SizedBox(
            height: 44,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.logout_rounded, size: 18, color: AppColors.danger),
              const SizedBox(width: 10),
              Text('Cerrar sesión', style: AppText.body(14, color: AppColors.danger)),
            ]),
          ),
        ),
      ]),
    );
  }
}
