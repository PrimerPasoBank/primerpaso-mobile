import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../routing/routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';

/// Barra inferior de 5 pestañas (alto 84).
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.current});
  final String current;

  static const _items = [
    ('Inicio', Icons.home_outlined, Routes.home),
    ('Análisis', Icons.bar_chart_rounded, Routes.analisis),
    ('Pagos', Icons.send_outlined, Routes.enviar),
    ('Tarjetas', Icons.credit_card_outlined, Routes.tarjeta),
    ('Perfil', Icons.person_outline_rounded, Routes.perfil),
  ];

  @override
  Widget build(BuildContext context) => Container(
        height: Dim.nav,
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
        decoration: const BoxDecoration(
          color: AppColors.surfaceNav,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        child: Row(children: [
          for (final it in _items)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.go(it.$3),
                child: Column(children: [
                  Icon(it.$2,
                      size: 22,
                      color: it.$3 == current ? AppColors.accent : AppColors.textMuted),
                  const SizedBox(height: 4),
                  Text(it.$1,
                      style: AppText.body(11,
                          color: it.$3 == current
                              ? AppColors.accent
                              : AppColors.textMuted)),
                ]),
              ),
            ),
        ]),
      );
}
