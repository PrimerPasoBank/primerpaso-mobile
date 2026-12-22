import 'package:material_ui/material_ui.dart';

import '../../../core/format/money.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../model/movimiento.dart';

/// Fila de movimiento reutilizada en Inicio, Cuenta y otros módulos.
class MovimientoTile extends StatelessWidget {
  const MovimientoTile(this.m, {super.key, this.onTap, this.detalleCompleto = true});
  final Movimiento m;
  final VoidCallback? onTap;
  final bool detalleCompleto;

  @override
  Widget build(BuildContext context) => ListRow(
        onTap: onTap,
        minHeight: 56,
        leading: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: AppColors.surfaceAlt, borderRadius: BorderRadius.circular(14)),
          child: Text(m.inicial,
              style: AppText.body(14, weight: FontWeight.w600, color: AppColors.accent)),
        ),
        title: m.nombre,
        subtitle: m.detalle,
        trailing: Text(formatMoney(m.monto, sign: true),
            style: AppText.body(14,
                weight: FontWeight.w600,
                color: m.esIngreso ? AppColors.accent : AppColors.text)),
      );
}
