import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/tarjeta_viewmodel.dart';

class TarjetaView extends StatelessWidget {
  const TarjetaView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TarjetaViewModel(),
      child: Consumer<TarjetaViewModel>(
        builder: (context, vm, _) => AppScreen(
          nav: const AppBottomNav(current: Routes.tarjeta),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const TopBar(
              title: 'Tarjetas',
              trailing: CircleIconButton(
                  icon: Icons.add_rounded, onTap: null, label: 'Añadir tarjeta'),
            ),
            const SizedBox(height: 18),
            Container(
              height: 206,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: AppColors.accent, borderRadius: BorderRadius.circular(24)),
              child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('PrimerPaso',
                      style: AppText.display(22,
                          weight: FontWeight.w700, spacing: -0.5, color: AppColors.bg)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        color: AppColors.bg, borderRadius: BorderRadius.circular(999)),
                    child: Text('Física · Metal',
                        style: AppText.body(12,
                            weight: FontWeight.w600, color: AppColors.accent)),
                  ),
                ]),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('•••• 4821',
                        style: AppText.display(20, spacing: 3, color: AppColors.bg)),
                    const SizedBox(height: 4),
                    Text('Ana Morales · vence 09/30',
                        style: AppText.body(13, weight: FontWeight.w500, color: AppColors.bg)),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            // PENDIENTE: acciones de Congelar, Ver datos y Virtual 1 uso.
            const Row(children: [
              Expanded(child: _Accion('Congelar', Icons.ac_unit_rounded)),
              SizedBox(width: 8),
              Expanded(child: _Accion('Ver datos', Icons.visibility_outlined)),
              SizedBox(width: 8),
              Expanded(
                  child: _Accion('Virtual 1 uso', Icons.auto_awesome,
                      bg: AppColors.violetSoft, fg: AppColors.violetText)),
            ]),
            const SizedBox(height: 22),
            Text('Seguridad', style: AppText.display(18)),
            const SizedBox(height: 6),
            for (final o in vm.opciones)
              SwitchRow(
                title: o.nombre,
                description: o.descripcion,
                value: o.activa,
                onChanged: (v) => vm.alternar(o, v),
              ),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Límite mensual', style: AppText.body(14)),
              Text(r'$1.500', style: AppText.body(14, weight: FontWeight.w700)),
            ]),
            const SizedBox(height: 8),
            const ProgressBar(0.42, height: 6),
          ]),
        ),
      ),
    );
  }
}

class _Accion extends StatelessWidget {
  const _Accion(this.label, this.icon, {this.bg = AppColors.surfaceAlt, this.fg = AppColors.text});
  final String label;
  final IconData icon;
  final Color bg, fg;

  @override
  Widget build(BuildContext context) => Container(
        height: 64,
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(18)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 20, color: fg),
          const SizedBox(height: 6),
          Text(label, style: AppText.body(12, color: fg)),
        ]),
      );
}
