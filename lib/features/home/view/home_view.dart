import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';
import '../../accounts/data/movimientos_repository.dart';
import '../../accounts/view/movimiento_tile.dart';
import '../viewmodel/home_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(MovimientosFake()),
      child: Consumer<HomeViewModel>(builder: (context, vm, _) {
        return AppScreen(
          nav: const AppBottomNav(current: Routes.home),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              GestureDetector(
                  onTap: () => context.go(Routes.perfil), child: const Avatar('AM')),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () => context.go(Routes.asistente),
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                        color: AppColors.surfaceAlt,
                        borderRadius: BorderRadius.circular(22)),
                    child: Row(children: [
                      const Icon(Icons.search_rounded, size: 18, color: AppColors.textMuted),
                      const SizedBox(width: 8),
                      Text('Pregúntale a PrimerPaso',
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body(14, color: AppColors.textMuted)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              CircleIconButton(
                  icon: Icons.notifications_none_rounded,
                  label: 'Notificaciones',
                  onTap: () => context.go(Routes.notificaciones)),
            ]),
            const SizedBox(height: 28),
            Text('Patrimonio total', style: AppText.body(14, color: AppColors.textMuted)),
            const SizedBox(height: 6),
            Text.rich(TextSpan(children: [
              TextSpan(text: vm.patrimonioEnteros),
              TextSpan(
                  text: vm.patrimonioDecimales,
                  style: AppText.display(28, color: AppColors.textMuted)),
            ]), style: AppText.display(44, spacing: -1, height: 1.05)),
            const SizedBox(height: 6),
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: AppColors.accentSoft, borderRadius: BorderRadius.circular(999)),
                child: Text(vm.variacion,
                    style: AppText.body(13, weight: FontWeight.w600, color: AppColors.accent)),
              ),
              const SizedBox(width: 8),
              Text(vm.resumen, style: AppText.body(13, color: AppColors.textMuted)),
            ]),
            const SizedBox(height: 18),
            Row(children: [
              for (var i = 0; i < vm.monedas.length; i++) ...[
                Pill(vm.monedas[i],
                    selected: i == 0,
                    outlined: true,
                    // El diseño abre Cuenta con USD, EUR o BOB (PENDIENTE: cuenta por moneda).
                    onTap: i == 0 ? null : () => context.go(Routes.cuenta)),
                const SizedBox(width: 8),
              ],
            ]),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _Accion(Icons.add_rounded, 'Añadir', () => context.go(Routes.anadir), primary: true),
              _Accion(Icons.send_outlined, 'Enviar', () => context.go(Routes.enviar)),
              _Accion(Icons.swap_horiz_rounded, 'Cambiar', () => context.go(Routes.cambio)),
              _Accion(Icons.account_balance_outlined, 'Préstamos', () => context.go(Routes.prestamos)),
            ]),
            if (vm.sugerenciaVisible) ...[
              const SizedBox(height: 20),
              AppCard(
                color: AppColors.violetSoft,
                padding: const EdgeInsets.all(16),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const IconTile(Icons.auto_awesome,
                      bg: AppColors.violet, fg: AppColors.bg, size: 36, radius: 12),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      rich([
                        ('Gastaste ', false),
                        ('18% menos', true),
                        (' en restaurantes. ¿Movemos ', false),
                        (r'$120', true),
                        (' a tu meta “Viaje a Japón”?', false),
                      ]),
                      const SizedBox(height: 10),
                      Row(children: [
                        Pill(r'Mover $120',
                            bg: AppColors.violet,
                            fg: AppColors.bg,
                            height: 32,
                            bold: true,
                            onTap: () => context.go(Routes.meta)),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: vm.descartarSugerencia,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            child: Text('Ahora no',
                                style: AppText.body(13, color: AppColors.violetText)),
                          ),
                        ),
                      ]),
                    ]),
                  ),
                ]),
              ),
            ],
            const SizedBox(height: 22),
            SectionTitle('Movimientos',
                action: 'Ver todo', onAction: () => context.go(Routes.cuenta)),
            const SizedBox(height: 8),
            for (final m in vm.movimientos)
              MovimientoTile(m, onTap: () => context.go(Routes.movimiento)),
          ]),
        );
      }),
    );
  }
}

class _Accion extends StatelessWidget {
  const _Accion(this.icon, this.label, this.onTap, {this.primary = false});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 76,
          child: Column(children: [
            IconTile(icon,
                size: 52,
                radius: 18,
                bg: primary ? AppColors.accent : AppColors.surfaceAlt,
                fg: primary ? AppColors.bg : AppColors.text),
            const SizedBox(height: 8),
            Text(label, style: AppText.body(12)),
          ]),
        ),
      );
}
