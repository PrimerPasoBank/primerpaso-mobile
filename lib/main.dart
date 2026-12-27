import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:provider/provider.dart';

import 'core/api/backend.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PrimerPasoApp());
}

class PrimerPasoApp extends StatefulWidget {
  const PrimerPasoApp({super.key});

  @override
  State<PrimerPasoApp> createState() => _PrimerPasoAppState();
}

class _PrimerPasoAppState extends State<PrimerPasoApp> {
  late final Backend _backend;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _backend = Backend();
    _router = crearRouter(_backend);
    unawaited(_backend.restaurar());
  }

  @override
  void dispose() {
    _router.dispose();
    _backend.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider.value(
    value: _backend,
    child: MaterialApp.router(
      title: 'PrimerPaso',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    ),
  );
}
