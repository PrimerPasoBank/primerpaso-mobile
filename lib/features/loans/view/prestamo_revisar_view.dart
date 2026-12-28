import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format/money.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';
import '../model/simulacion.dart';

class PrestamoRevisarView extends StatefulWidget {
  const PrestamoRevisarView({super.key, this.simulacion});
  final SimulacionPrestamo? simulacion;

  @override
  State<PrestamoRevisarView> createState() => _PrestamoRevisarViewState();
}

class _PrestamoRevisarViewState extends State<PrestamoRevisarView> {
  static const _usos = ['Viaje', 'Estudios', 'Hogar', 'Deudas', 'Otro'];
  int _uso = 0;
  bool _acepta = true;

  @override
  Widget build(BuildContext context) {
    final s = widget.simulacion ?? const SimulacionPrestamo(monto: 5000, meses: 24);
    return AppScreen(
      bottom: _acepta
          ? PrimaryButton(
              label: 'Firmar con Face ID',
              icon: Icons.face_unlock_outlined,
              onTap: () => context.go(Routes.prestamoOk, extra: s))
          : const Column(mainAxisSize: MainAxisSize.min, children: [
              ErrorLine('Acepta el contrato para firmar'),
              SizedBox(height: 10),
              PrimaryButton(
                  label: 'Firmar con Face ID',
                  icon: Icons.face_unlock_outlined,
                  kind: BtnKind.secondary,
                  onTap: null),
            ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TopBar(title: 'Revisa y firma', onBack: () => context.go(Routes.prestamoSim)),
        const SizedBox(height: 18),
        InfoTable(vPad: 12, [
          ('Recibes', infoText(formatMoney(s.monto.toDouble()), w: FontWeight.w700)),
          ('Plazo', infoText('${s.meses} meses')),
          ('Cuota mensual', infoText(formatMoney(s.cuota), w: FontWeight.w700, color: AppColors.accent)),
          ('Tasa anual fija', infoText('14,5%')),
          // PENDIENTE: fórmula o valor real del costo financiero total.
          ('Costo financiero total', infoText('15,9% anual')),
          ('Seguro de desgravamen', infoText('Incluido')),
          ('Total a pagar', infoText(formatMoney(s.total))),
        ]),
        const SizedBox(height: 16),
        Text('Depositamos en', style: AppText.body(13, color: AppColors.textMuted)),
        const SizedBox(height: 8),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(children: [
            const IconTile(Icons.attach_money_rounded,
                bg: AppColors.accentSoft, fg: AppColors.accent, size: 36, radius: 12),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Cuenta en dólares', style: AppText.body(14, weight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text('1029 4821 77', style: AppText.body(12, color: AppColors.textMuted)),
              ]),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ]),
        ),
        const SizedBox(height: 16),
        Text('¿Para qué lo usarás?', style: AppText.body(13, color: AppColors.textMuted)),
        const SizedBox(height: 8),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (var i = 0; i < _usos.length; i++)
            Pill(_usos[i],
                selected: i == _uso, height: 34, onTap: () => setState(() => _uso = i)),
        ]),
        const SizedBox(height: 16),
        AppCheck(
          value: _acepta,
          onChanged: (v) => setState(() => _acepta = v),
          child: Text('Leí y acepto el contrato y la hoja de resumen.',
              style: AppText.body(13, height: 1.45, color: AppColors.textMuted)),
        ),
      ]),
    );
  }
}
