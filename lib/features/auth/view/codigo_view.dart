import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/codigo_viewmodel.dart';
import 'registro_view.dart';

class CodigoView extends StatefulWidget {
  const CodigoView({super.key});
  @override
  State<CodigoView> createState() => _CodigoViewState();
}

class _CodigoViewState extends State<CodigoView> {
  final _ctrls = List.generate(CodigoViewModel.longitud, (_) => TextEditingController());
  final _nodes = List.generate(CodigoViewModel.longitud, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _ctrls) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CodigoViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.read<CodigoViewModel>();
          return AppScreen(
            bottom: PrimaryButton(
                label: 'Verificar y entrar', onTap: () => context.go(Routes.home)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              TopBar(title: 'Verificación', onBack: () => context.go(Routes.registro)),
              const SizedBox(height: 16),
              const StepBar(step: 2),
              const SizedBox(height: 22),
              Text('Revisa tu teléfono', style: AppText.display(24)),
              const SizedBox(height: 8),
              Text('Enviamos un código de 6 dígitos a tu número terminado en 482.',
                  style: AppText.body(15, height: 1.5, color: AppColors.textMuted)),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                for (var i = 0; i < CodigoViewModel.longitud; i++)
                  DigitBox(
                    index: i,
                    controller: _ctrls[i],
                    focusNode: _nodes[i],
                    onChanged: (v) {
                      vm.setDigito(i, v);
                      if (v.isNotEmpty && i < CodigoViewModel.longitud - 1) {
                        _nodes[i + 1].requestFocus();
                      }
                    },
                  ),
              ]),
              const SizedBox(height: 14),
              rich([('¿No llegó? Reenviar en ', false), ('0:42', true)],
                  size: 13, color: AppColors.textMuted),
              const SizedBox(height: 30),
              Text('Luego, verifica tu identidad', style: AppText.display(18)),
              const SizedBox(height: 12),
              const _IdTile(
                  icon: Icons.credit_card_outlined,
                  bg: AppColors.accentSoft,
                  fg: AppColors.accent,
                  title: 'Foto de tu carnet',
                  desc: 'Ambos lados, con buena luz'),
              const SizedBox(height: 10),
              const _IdTile(
                  icon: Icons.face_retouching_natural,
                  bg: AppColors.violetSoft,
                  fg: AppColors.violetText,
                  title: 'Selfie en video',
                  desc: '3 segundos, sin lentes oscuros'),
            ]),
          );
        },
      ),
    );
  }
}

class _IdTile extends StatelessWidget {
  const _IdTile({required this.icon, required this.bg, required this.fg, required this.title, required this.desc});
  final IconData icon;
  final Color bg, fg;
  final String title, desc;

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          IconTile(icon, bg: bg, fg: fg),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppText.body(14, weight: FontWeight.w500)),
            const SizedBox(height: 2),
            Text(desc, style: AppText.body(12, color: AppColors.textMuted)),
          ]),
        ]),
      );
}
