import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/ajustes_viewmodel.dart';

class AjustesView extends StatelessWidget {
  const AjustesView({super.key});

  @override
  Widget build(BuildContext context) {
    Widget valor(String v) => Row(mainAxisSize: MainAxisSize.min, children: [
          Text(v, style: AppText.body(14, color: AppColors.textMuted)),
          const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textMuted),
        ]);
    return ChangeNotifierProvider(
      create: (_) => AjustesViewModel(),
      child: Consumer<AjustesViewModel>(
        builder: (context, vm, _) => AppScreen(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(title: 'Ajustes', onBack: () => context.go(Routes.perfil)),
            const SizedBox(height: 18),
            Text('Seguridad', style: AppText.display(18)),
            for (final a in vm.seguridad)
              SwitchRow(
                  title: a.nombre,
                  description: a.descripcion,
                  value: a.activo,
                  onChanged: (v) => vm.alternar(a, v)),
            ListRow(
              minHeight: 56,
              chevron: true,
              onTap: () => context.go(Routes.pin),
              leading: const IconTile(Icons.lock_outline_rounded),
              title: 'Cambiar PIN',
              subtitle: 'Último cambio hace 3 meses',
            ),
            ListRow(
              minHeight: 56,
              chevron: true,
              onTap: () => context.go(Routes.notificaciones),
              leading: const IconTile(Icons.devices_rounded),
              title: 'Dispositivos conectados',
              subtitle: '2 dispositivos',
            ),
            const SizedBox(height: 18),
            Text('Preferencias', style: AppText.display(18)),
            // PENDIENTE: pantallas de Idioma, Moneda principal y Tema.
            ListRow(minHeight: 52, leading: const IconTile(Icons.language_rounded), title: 'Idioma', trailing: valor('Español')),
            ListRow(minHeight: 52, leading: const IconTile(Icons.attach_money_rounded), title: 'Moneda principal', trailing: valor('USD')),
            ListRow(minHeight: 52, leading: const IconTile(Icons.dark_mode_outlined), title: 'Tema', trailing: valor('Oscuro')),
          ]),
        ),
      ),
    );
  }
}
