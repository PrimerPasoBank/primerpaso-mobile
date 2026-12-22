import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/registro_viewmodel.dart';

class RegistroView extends StatelessWidget {
  const RegistroView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RegistroViewModel(),
      child: Consumer<RegistroViewModel>(
        builder: (context, vm, _) => AppScreen(
          bottom: PrimaryButton(
              label: 'Continuar', onTap: () => context.go(Routes.codigo)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(title: 'Crear cuenta', onBack: () => context.go(Routes.bienvenida)),
            const SizedBox(height: 16),
            const StepBar(step: 1),
            const SizedBox(height: 18),
            Text('Tarda menos de 3 minutos. Solo necesitas tu carnet de identidad.',
                style: AppText.body(15, height: 1.5, color: AppColors.textMuted)),
            const SizedBox(height: 22),
            const AppTextField(label: 'Nombre completo'),
            const SizedBox(height: 16),
            const AppTextField(
                label: 'Correo electrónico',
                hint: 'tu@correo.com',
                keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 16),
            const AppTextField(
                label: 'Teléfono',
                hint: '7XX XXXXX',
                prefix: '+591',
                keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            AppCheck(
              value: vm.aceptaTerminos,
              onChanged: vm.toggleTerminos,
              child: Text('Acepto los términos y la política de privacidad.',
                  style: AppText.body(13, height: 1.45, color: AppColors.textMuted)),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Barra de 3 pasos con texto "Paso N de 3".
class StepBar extends StatelessWidget {
  const StepBar({super.key, required this.step});
  final int step;

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          for (var i = 1; i <= 3; i++) ...[
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: i <= step ? AppColors.accent : AppColors.track,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (i < 3) const SizedBox(width: 6),
          ],
        ]),
        const SizedBox(height: 8),
        Text('Paso $step de 3',
            style: AppText.body(12, color: AppColors.textMuted)),
      ]);
}
