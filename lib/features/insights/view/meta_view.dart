import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/meta_viewmodel.dart';

class MetaView extends StatelessWidget {
  const MetaView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MetaViewModel(),
      child: Consumer<MetaViewModel>(
        builder: (context, vm, _) => AppScreen(
          bottom: Row(children: [
            Expanded(
                child: PrimaryButton(
                    label: 'Añadir a la meta', onTap: () => context.go(Routes.anadir))),
            const SizedBox(width: 10),
            const SizedBox(
                width: 120,
                child: PrimaryButton(label: 'Retirar', kind: BtnKind.secondary, onTap: null)),
          ]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(title: vm.nombre, onBack: () => context.go(Routes.analisis)),
            const SizedBox(height: 18),
            Center(
              child: RingProgress(
                value: vm.progreso,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(r'$2.150', style: AppText.display(32)),
                  const SizedBox(height: 2),
                  Text(r'de $4.000 · 54%',
                      style: AppText.body(13, color: AppColors.textMuted)),
                ]),
              ),
            ),
            const SizedBox(height: 14),
            TipCard(
              child: rich([
                ('A este ritmo llegas en ', false),
                ('agosto 2027', true),
                (', dos meses antes de tu viaje.', false),
              ], size: 13),
            ),
            const SizedBox(height: 20),
            Text('Ahorro automático', style: AppText.display(18)),
            const SizedBox(height: 2),
            for (final r in vm.reglas)
              SwitchRow(
                  title: r.nombre,
                  description: r.descripcion,
                  value: r.activo,
                  onChanged: (v) => vm.alternar(r, v)),
          ]),
        ),
      ),
    );
  }
}
