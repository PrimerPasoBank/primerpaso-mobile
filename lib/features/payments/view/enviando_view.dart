import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

/// Procesando envío. PENDIENTE: avanzar solo a EnvioOk al responder el servicio
/// (el diseño ofrece un enlace manual "Ver comprobante cuando termine").
class EnviandoView extends StatelessWidget {
  const EnviandoView({super.key});

  Widget _paso(String t, {required bool hecho}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          hecho
              ? const IconTile(Icons.check_rounded,
                  bg: AppColors.accentSoft, fg: AppColors.accent, size: 24, radius: 12)
              : const SizedBox(
                  width: 24,
                  height: 24,
                  child: Padding(
                    padding: EdgeInsets.all(3),
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.accent),
                  )),
          const SizedBox(width: 12),
          Text(t, style: AppText.body(14)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      padTop: 110,
      bottom: GestureDetector(
        onTap: () => context.go(Routes.envioOk),
        child: Text('Ver comprobante cuando termine',
            style: AppText.body(14, weight: FontWeight.w600, color: AppColors.accent)),
      ),
      child: Column(children: [
        Semantics(
          liveRegion: true,
          child: Column(children: [
            const SizedBox(
                width: 56,
                height: 56,
                child: CircularProgressIndicator(strokeWidth: 5, color: AppColors.accent)),
            const SizedBox(height: 24),
            Text(r'Enviando $150…', style: AppText.display(28)),
            const SizedBox(height: 8),
            Text('Suele tardar menos de 5 segundos',
                style: AppText.body(14, color: AppColors.textMuted)),
          ]),
        ),
        const SizedBox(height: 30),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(children: [
            _paso('Verificando a Lucía Rojas', hecho: true),
            _paso('Convirtiendo a bolivianos', hecho: true),
            _paso('Depositando en Banco Unión', hecho: false),
          ]),
        ),
        const SizedBox(height: 16),
        Text('Puedes cerrar la app, te avisaremos al terminar.',
            textAlign: TextAlign.center,
            style: AppText.body(13, color: AppColors.textMuted)),
      ]),
    );
  }
}
