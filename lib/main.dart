import 'package:material_ui/material_ui.dart';

import 'package:provider/provider.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/accounts/data/movimientos_repository.dart';

void main() {
  runApp(const PrimerPasoApp());
}

class PrimerPasoApp extends StatelessWidget {
  const PrimerPasoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<MovimientosRepository>(
      create: (_) => MovimientosFake(),
      child: MaterialApp.router(
      title: 'PrimerPaso',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: appRouter,
    ));
  }
}
