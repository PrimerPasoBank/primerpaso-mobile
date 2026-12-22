import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format/money.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../model/simulacion.dart';

class PrestamoOkView extends StatelessWidget {
  const PrestamoOkView({super.key, this.simulacion});
  final SimulacionPrestamo? simulacion;

  @override
  Widget build(BuildContext context) {
    final s = simulacion ?? const SimulacionPrestamo(monto: 5000, meses: 24);
    return AppScreen(
      padTop: 100,
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        PrimaryButton(
            label: 'Ver plan de cuotas',
            kind: BtnKind.secondary,
            onTap: () => context.go(Routes.miPrestamo)),
        const SizedBox(height: 10),
        PrimaryButton(label: 'Volver al inicio', onTap: () => context.go(Routes.home)),
      ]),
      child: Column(children: [
        const SuccessBadge(),
        const SizedBox(height: 24),
        Text('¡Préstamo aprobado!', style: AppText.display(30)),
        const SizedBox(height: 14),
        Text('${formatWhole(s.monto)} ya están en tu\ncuenta en dólares.',
            textAlign: TextAlign.center,
            style: AppText.body(16, height: 1.5, color: AppColors.textMuted)),
        const SizedBox(height: 30),
        // PENDIENTE: las fechas deben calcularse; el prototipo las trae fijas.
        InfoTable(vPad: 12, [
          ('Cuota mensual', infoText(formatMoney(s.cuota))),
          ('Primera cuota', infoText('5 de febrero de 2027')),
          ('Última cuota', infoText('5 de enero de 2029')),
          ('Débito automático', infoText('Activado', color: AppColors.accent)),
        ]),
        const SizedBox(height: 14),
        const TipCard(
            icon: Icons.notifications_none_rounded,
            child: Text('Te aviso 3 días antes de cada cuota y si tu saldo no alcanza.',
                style: TextStyle(fontSize: 13, height: 1.4))),
      ]),
    );
  }
}
