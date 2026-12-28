import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/api/backend.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';

class PerfilView extends StatefulWidget {
  const PerfilView({super.key});

  @override
  State<PerfilView> createState() => _PerfilViewState();
}

class _PerfilViewState extends State<PerfilView> {
  bool _cerrando = false;

  Future<void> _cerrar() async {
    setState(() => _cerrando = true);
    try {
      await context.read<Backend>().cerrarSesion();
    } on Exception {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Se cerró la sesión en el teléfono.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final usuario = context.watch<Backend>().usuario;
    if (usuario == null) return const SizedBox.shrink();
    final nombre = usuario['fullName'] as String?;
    final email = usuario['email'] as String;
    final handle = usuario['handle'] as String?;
    return AppScreen(
      bottom: PrimaryButton(
        label: _cerrando ? 'Cerrando sesión…' : 'Cerrar sesión',
        kind: BtnKind.secondary,
        onTap: _cerrando ? null : _cerrar,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBar(title: 'Perfil', onBack: () => context.go(Routes.home)),
          const SizedBox(height: 24),
          if (nombre != null) Text(nombre, style: AppText.display(24)),
          Text(email),
          if (handle != null) Text('@$handle'),
        ],
      ),
    );
  }
}
