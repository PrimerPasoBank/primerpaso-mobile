import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// Cuenta bloqueada tras 3 PIN incorrectos o un inicio de sesión sospechoso.
/// PENDIENTE: destino de "Hablar con soporte".
class PinBloqueadoView extends StatelessWidget {
  const PinBloqueadoView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      padTop: 90,
      bottom: Column(mainAxisSize: MainAxisSize.min, children: [
        PrimaryButton(
            label: 'Verificar mi identidad', onTap: () => context.go(Routes.codigo)),
        const SizedBox(height: 10),
        const PrimaryButton(label: 'Hablar con soporte', kind: BtnKind.secondary, onTap: null),
      ]),
      child: Column(children: [
        const StatusIcon(Icons.lock_outline_rounded),
        const SizedBox(height: 24),
        Semantics(
            liveRegion: true,
            child: Text('Bloqueamos tu cuenta', style: AppText.display(30))),
        const SizedBox(height: 12),
        Text('Fue por seguridad. Tu dinero está a salvo y nadie puede moverlo mientras tanto.',
            textAlign: TextAlign.center,
            style: AppText.body(16, height: 1.5, color: AppColors.textMuted)),
        const SizedBox(height: 30),
        const AppCard(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Column(children: [
            _Fila(Icons.verified_user_outlined, 'Verifica que eres tú',
                'Selfie en video y código por SMS, 2 minutos'),
            _Fila(Icons.ac_unit_rounded, 'Tus tarjetas están congeladas',
                'Se reactivan al verificarte'),
          ]),
        ),
      ]),
    );
  }
}

class _Fila extends StatelessWidget {
  const _Fila(this.icon, this.titulo, this.detalle);
  final IconData icon;
  final String titulo, detalle;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          IconTile(icon, size: 36, radius: 12),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(titulo, style: AppText.body(14, weight: FontWeight.w500)),
              const SizedBox(height: 2),
              Text(detalle, style: AppText.body(12, color: AppColors.textMuted)),
            ]),
          ),
        ]),
      );
}
