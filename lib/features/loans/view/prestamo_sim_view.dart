import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/format/money.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/simulador_viewmodel.dart';

class PrestamoSimView extends StatelessWidget {
  const PrestamoSimView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SimuladorViewModel(),
      child: Consumer<SimuladorViewModel>(builder: (context, vm, _) {
        final s = vm.simulacion;
        return AppScreen(
          bottom: Column(mainAxisSize: MainAxisSize.min, children: [
            PrimaryButton(
                label: 'Continuar',
                onTap: () => context.go(Routes.prestamoRevisar, extra: s)),
            const SizedBox(height: 10),
            Text('Simulación referencial. La tasa final depende de tu evaluación.',
                textAlign: TextAlign.center,
                style: AppText.body(11, color: AppColors.textMuted)),
          ]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(title: 'Simula tu préstamo', onBack: () => context.go(Routes.prestamos)),
            const SizedBox(height: 20),
            Text('¿Cuánto necesitas?', style: AppText.body(13, color: AppColors.textMuted)),
            const SizedBox(height: 4),
            Text(formatWhole(s.monto), style: AppText.display(52, spacing: -1.5, height: 1.05)),
            const SizedBox(height: 12),
            Row(children: [
              for (var i = 0; i < SimuladorViewModel.montos.length; i++) ...[
                Expanded(
                  child: Pill(formatWhole(SimuladorViewModel.montos[i]),
                      selected: i == vm.montoIndex,
                      height: 40,
                      bold: true,
                      onTap: () => vm.elegirMonto(i)),
                ),
                if (i < SimuladorViewModel.montos.length - 1) const SizedBox(width: 6),
              ],
            ]),
            const SizedBox(height: 22),
            Text('¿En cuántos meses?', style: AppText.body(13, color: AppColors.textMuted)),
            const SizedBox(height: 8),
            Row(children: [
              for (var i = 0; i < SimuladorViewModel.plazos.length; i++) ...[
                Expanded(
                  child: Pill('${SimuladorViewModel.plazos[i]} m',
                      selected: i == vm.plazoIndex,
                      height: 48,
                      bold: true,
                      onTap: () => vm.elegirPlazo(i)),
                ),
                if (i < SimuladorViewModel.plazos.length - 1) const SizedBox(width: 8),
              ],
            ]),
            const SizedBox(height: 20),
            AppCard(
              padding: const EdgeInsets.all(18),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Cuota mensual', style: AppText.body(14, color: AppColors.textMuted)),
                  Text(formatMoney(s.cuota),
                      style: AppText.display(32, color: AppColors.accent)),
                ]),
                const SizedBox(height: 8),
                _Fila('Tasa anual fija', '14,5%'),
                _Fila('Intereses totales', formatMoney(s.intereses)),
                _Fila('Total a pagar', formatMoney(s.total)),
                // PENDIENTE: fecha de la primera cuota calculada.
                _Fila('Primera cuota', '5 de febrero', last: true),
              ]),
            ),
            const SizedBox(height: 12),
            Row(children: [
              const Icon(Icons.check_circle_outline_rounded, size: 16, color: AppColors.textMuted),
              const SizedBox(width: 8),
              Text('Paga antes cuando quieras, sin penalidad.',
                  style: AppText.body(13, color: AppColors.textMuted)),
            ]),
          ]),
        );
      }),
    );
  }
}

class _Fila extends StatelessWidget {
  const _Fila(this.l, this.v, {this.last = false});
  final String l, v;
  final bool last;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
            border: last ? null : const Border(bottom: BorderSide(color: AppColors.divider))),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(l, style: AppText.body(14, color: AppColors.textMuted)),
          Text(v, style: AppText.body(14)),
        ]),
      );
}
