import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/widgets.dart';

/// Estado de carga (skeleton) de la pantalla de inicio.
/// PENDIENTE: el diseño no indica cuándo se muestra; se espera usarlo en
/// `HomeView` mientras el servicio de cuentas responde.
class CargandoView extends StatelessWidget {
  const CargandoView({super.key});

  Widget _fila() => const Row(children: [
        Skeleton(width: 40, height: 40, radius: 14),
        SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            FractionallySizedBox(widthFactor: 0.7, child: Skeleton(height: 12, radius: 6)),
            SizedBox(height: 6),
            FractionallySizedBox(widthFactor: 0.4, child: Skeleton(height: 10, radius: 5)),
          ]),
        ),
        Skeleton(width: 60, height: 14, radius: 7),
      ]);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Cargando tu cuenta',
      child: AppScreen(
        nav: const AppBottomNav(current: Routes.home),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [
            Skeleton(width: 44, height: 44, radius: 22),
            SizedBox(width: 12),
            Expanded(child: Skeleton(height: 44, radius: 22)),
            SizedBox(width: 12),
            Skeleton(width: 44, height: 44, radius: 22),
          ]),
          const SizedBox(height: 28),
          const Skeleton(width: 120, height: 14, radius: 7),
          const SizedBox(height: 10),
          const Skeleton(width: 220, height: 44, radius: 12),
          const SizedBox(height: 10),
          const Skeleton(width: 160, height: 20, radius: 10),
          const SizedBox(height: 20),
          const Row(children: [
            Skeleton(width: 64, height: 36, radius: 18),
            SizedBox(width: 8),
            Skeleton(width: 64, height: 36, radius: 18),
            SizedBox(width: 8),
            Skeleton(width: 64, height: 36, radius: 18),
            SizedBox(width: 8),
            Skeleton(width: 64, height: 36, radius: 18),
          ]),
          const SizedBox(height: 20),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Skeleton(width: 52, height: 52, radius: 18),
            Skeleton(width: 52, height: 52, radius: 18),
            Skeleton(width: 52, height: 52, radius: 18),
            Skeleton(width: 52, height: 52, radius: 18),
          ]),
          const SizedBox(height: 22),
          const Skeleton(height: 110, radius: 22),
          const SizedBox(height: 22),
          for (var i = 0; i < 3; i++) ...[_fila(), const SizedBox(height: 16)],
          const SizedBox(height: 2),
          Center(
            child: Text('Cargando tu cuenta…',
                style: AppText.body(13, color: AppColors.textMuted)),
          ),
        ]),
      ),
    );
  }
}
