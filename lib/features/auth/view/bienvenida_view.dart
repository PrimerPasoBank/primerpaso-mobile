import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

class BienvenidaView extends StatelessWidget {
  const BienvenidaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              right: -120,
              top: 60,
              child: Container(
                width: 360,
                height: 360,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.accentSoft, width: 48),
                ),
              ),
            ),
            Positioned(
              right: 40,
              top: 230,
              child: Container(
                width: 140,
                height: 140,
                decoration: const BoxDecoration(
                  color: AppColors.violet,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 44, 20, 0),
              child: Text(
                'primerpaso',
                style: AppText.display(
                  26,
                  weight: FontWeight.w700,
                  spacing: -0.5,
                  color: AppColors.accent,
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              top: 400,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tu dinero,\nmás inteligente.',
                    style: AppText.display(44, spacing: -1.5, height: 1.02),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Cuentas en varias monedas, envíos sin comisión y un asistente que te ayuda a ahorrar.',
                    style: AppText.body(
                      16,
                      height: 1.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Pill('Sin comisiones', icon: Icons.check_rounded),
                      Pill('Fondos protegidos', icon: Icons.shield_outlined),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 28,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PrimaryButton(
                    label: 'Crear cuenta gratis',
                    onTap: () => context.go(Routes.registro),
                  ),
                  const SizedBox(height: 10),
                  PrimaryButton(
                    label: 'Ya tengo cuenta',
                    kind: BtnKind.secondary,
                    onTap: () => context.go(Routes.ingreso),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
