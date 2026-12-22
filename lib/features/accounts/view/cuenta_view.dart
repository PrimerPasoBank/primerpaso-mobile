import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';
import '../data/movimientos_repository.dart';
import 'movimiento_tile.dart';

class CuentaView extends StatelessWidget {
  const CuentaView({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = context.read<MovimientosRepository>();
    final movs = repo.deCuenta();
    final dias = movs.map((m) => m.dia).toSet().toList();
    return AppScreen(
      nav: const AppBottomNav(current: Routes.home),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(
          title: 'Dólares',
          onBack: () => context.go(Routes.home),
          trailing: const Pill('USD', bg: AppColors.accentSoft, fg: AppColors.accent, bold: true),
        ),
        const SizedBox(height: 22),
        Center(
          child: Column(children: [
            Text('Saldo disponible', style: AppText.body(14, color: AppColors.textMuted)),
            const SizedBox(height: 6),
            Text.rich(
              const TextSpan(children: [
                TextSpan(text: r'$8.210'),
                TextSpan(text: ',00', style: TextStyle(color: AppColors.textMuted, fontSize: 28)),
              ]),
              style: AppText.display(48, spacing: -1, height: 1),
            ),
            const SizedBox(height: 12),
            // PENDIENTE: copiar el número de cuenta.
            const Pill('Cuenta 1029 4821 77', icon: Icons.copy_rounded),
          ]),
        ),
        const SizedBox(height: 22),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _Acc(Icons.add_rounded, 'Añadir', () => context.go(Routes.anadir), primary: true),
          _Acc(Icons.send_outlined, 'Enviar', () => context.go(Routes.enviar)),
          _Acc(Icons.swap_horiz_rounded, 'Cambiar', () => context.go(Routes.cambio)),
          // PENDIENTE: destino de "Extracto".
          _Acc(Icons.description_outlined, 'Extracto', null),
        ]),
        const SizedBox(height: 22),
        Row(children: [
          Expanded(child: Text('Movimientos', style: AppText.display(18))),
          const Pill('Filtrar', height: 32),
        ]),
        for (final d in dias) ...[
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Text(d.toUpperCase(),
                style: AppText.body(12,
                    weight: FontWeight.w600, color: AppColors.textMuted)),
          ),
          for (final m in movs.where((m) => m.dia == d))
            MovimientoTile(m, onTap: () => context.go(Routes.movimiento)),
        ],
      ]),
    );
  }
}

class _Acc extends StatelessWidget {
  const _Acc(this.icon, this.label, this.onTap, {this.primary = false});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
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
