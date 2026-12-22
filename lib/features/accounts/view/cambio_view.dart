import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/cambio_viewmodel.dart';

class CambioView extends StatelessWidget {
  const CambioView({super.key});

  static const _serie = [
    Offset(0, 56.8), Offset(30, 45.1), Offset(60, 60), Offset(90, 36.6),
    Offset(120, 24.9), Offset(150, 38.7), Offset(180, 30.2), Offset(210, 15.3),
    Offset(240, 21.7), Offset(270, 10), Offset(300, 28.1), Offset(330, 21.7),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CambioViewModel(),
      child: Consumer<CambioViewModel>(
        builder: (context, vm, _) => AppScreen(
          bottom: Column(mainAxisSize: MainAxisSize.min, children: [
            PrimaryButton(label: 'Cambiar 500 USD', onTap: () => context.go(Routes.cuenta)),
            const SizedBox(height: 10),
            Text('Sin comisión hasta \$1.000 al mes',
                style: AppText.body(12, color: AppColors.textMuted)),
          ]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(title: 'Cambiar', onBack: () => context.go(Routes.home)),
            const SizedBox(height: 22),
            Stack(alignment: Alignment.center, children: [
              Column(children: [
                _Lado('Desde · saldo ${vm.desdeSaldo}', vm.desde, vm.desdeMoneda, AppColors.text),
                const SizedBox(height: 8),
                _Lado('A · saldo ${vm.aSaldo}', vm.a, vm.aMoneda, AppColors.accent),
              ]),
              // PENDIENTE: invertir monedas.
              const CircleIconButton(
                  icon: Icons.swap_vert_rounded,
                  onTap: null,
                  label: 'Invertir monedas',
                  bg: AppColors.accent,
                  fg: AppColors.bg),
            ]),
            const SizedBox(height: 14),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              rich([('1 USD = ', false), (vm.tasa, true)]),
              Text('Tasa fija 0:28', style: AppText.body(14, color: AppColors.accent)),
            ]),
            const SizedBox(height: 16),
            AppCard(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Últimos 30 días', style: AppText.body(13, color: AppColors.textMuted)),
                  Text('+0,36%', style: AppText.body(13, color: AppColors.accent)),
                ]),
                const SizedBox(height: 10),
                const LineChart(puntos: _serie, vbW: 330, vbH: 64, altura: 64),
              ]),
            ),
            const SizedBox(height: 12),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: SwitchRow(
                title: 'Cambio automático',
                description: 'Cambia solo cuando 1 USD llegue a 0,93 EUR',
                value: vm.cambioAutomatico,
                onChanged: vm.setAutomatico,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Lado extends StatelessWidget {
  const _Lado(this.etiqueta, this.valor, this.moneda, this.color);
  final String etiqueta, valor, moneda;
  final Color color;

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.all(18),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(etiqueta, style: AppText.body(13, color: AppColors.textMuted)),
            const SizedBox(height: 4),
            Text(valor, style: AppText.display(32, color: color)),
          ]),
          Pill(moneda, icon: Icons.expand_more_rounded, bold: true),
        ]),
      );
}
