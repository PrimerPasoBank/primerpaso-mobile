import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// Error de red. PENDIENTE: dato real de "último saldo guardado" (caché local)
/// y detección de conectividad; el diseño solo define la pantalla.
class SinConexionView extends StatelessWidget {
  const SinConexionView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      padTop: 100,
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        PrimaryButton(label: 'Reintentar', onTap: () => context.go(Routes.home)),
        const SizedBox(height: 10),
        PrimaryButton(
            label: 'Ver datos guardados',
            kind: BtnKind.secondary,
            onTap: () => context.go(Routes.home)),
      ]),
      child: Column(children: [
        const StatusIcon(Icons.wifi_off_rounded, bg: AppColors.surfaceAlt, fg: AppColors.text),
        const SizedBox(height: 24),
        Semantics(
            liveRegion: true, child: Text('Sin conexión', style: AppText.display(30))),
        const SizedBox(height: 12),
        Text('Tu dinero está seguro. Revisa tu wifi o datos móviles e inténtalo de nuevo.',
            textAlign: TextAlign.center,
            style: AppText.body(16, height: 1.5, color: AppColors.textMuted)),
        const SizedBox(height: 30),
        const AppCard(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(children: [
            IconTile(Icons.history_rounded, size: 36, radius: 12),
            SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r'Último saldo guardado: $12.480,50',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                SizedBox(height: 2),
                Text('Actualizado hoy a las 18:42',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }
}
