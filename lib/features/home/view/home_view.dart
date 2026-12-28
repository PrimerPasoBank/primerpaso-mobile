import 'package:material_ui/material_ui.dart';

import '../../accounts/view/cuenta_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => const CuentaView(inicio: true);
}
