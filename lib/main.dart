import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const PrimerPasoApp());
}

class PrimerPasoApp extends StatelessWidget {
  const PrimerPasoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'PrimerPaso',
      home: Scaffold(body: Center(child: Text('PrimerPaso'))),
    );
  }
}
