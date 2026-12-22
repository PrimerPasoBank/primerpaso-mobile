import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';

void main() {
  runApp(const PrimerPasoApp());
}

class PrimerPasoApp extends StatelessWidget {
  const PrimerPasoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PrimerPaso',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const Scaffold(body: Center(child: Text('PrimerPaso'))),
    );
  }
}
