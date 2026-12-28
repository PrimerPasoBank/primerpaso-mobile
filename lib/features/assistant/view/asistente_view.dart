import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/asistente_viewmodel.dart';

class AsistenteView extends StatefulWidget {
  const AsistenteView({super.key});
  @override
  State<AsistenteView> createState() => _AsistenteViewState();
}

class _AsistenteViewState extends State<AsistenteView> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AsistenteViewModel(),
      child: Consumer<AsistenteViewModel>(
        builder: (context, vm, _) => AppScreen(
          bottom: Column(mainAxisSize: MainAxisSize.min, children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                // Según el diseño, las sugerencias abren Meta y Análisis.
                Pill(vm.sugerencias[0], onTap: () => context.go(Routes.meta)),
                const SizedBox(width: 8),
                Pill(vm.sugerencias[1], onTap: () => context.go(Routes.analisis)),
              ]),
            ),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: TextField(
                    controller: _ctrl,
                    style: AppText.body(15),
                    cursorColor: AppColors.accent,
                    onSubmitted: (v) {
                      vm.enviar(v);
                      _ctrl.clear();
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Pregúntale a PrimerPaso…',
                      hintStyle: AppText.body(15, color: AppColors.textMuted),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // PENDIENTE: entrada por voz.
              const CircleIconButton(
                  icon: Icons.mic_none_rounded,
                  onTap: null,
                  label: 'Hablar',
                  size: 52,
                  bg: AppColors.accent,
                  fg: AppColors.bg),
            ]),
          ]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(
              title: 'PrimerPaso',
              onBack: () => context.go(Routes.home),
              trailing: const Pill('Asistente',
                  icon: Icons.auto_awesome,
                  bg: AppColors.violetSoft,
                  fg: AppColors.violetText,
                  height: 28),
            ),
            const SizedBox(height: 18),
            for (final m in vm.mensajes) ...[
              _Burbuja(m),
              const SizedBox(height: 12),
            ],
          ]),
        ),
      ),
    );
  }
}

class _Burbuja extends StatelessWidget {
  const _Burbuja(this.m);
  final MensajeChat m;

  @override
  Widget build(BuildContext context) {
    final u = m.deUsuario;
    final ancho = MediaQuery.sizeOf(context).width * (u ? 0.78 : 0.86);
    return Align(
      alignment: u ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: ancho),
        padding: EdgeInsets.all(u ? 12 : 14),
        decoration: BoxDecoration(
          color: u ? AppColors.accent : AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(u ? 20 : 6),
            bottomRight: Radius.circular(u ? 6 : 20),
          ),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(m.texto,
              style: AppText.body(14, height: 1.45, color: u ? AppColors.bg : AppColors.text)),
          if (m.barras != null) ...[
            const SizedBox(height: 10),
            SizedBox(
              height: 60,
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                for (var i = 0; i < m.barras!.length; i++) ...[
                  Expanded(
                    child: FractionallySizedBox(
                      heightFactor: m.barras![i],
                      child: Container(
                        decoration: BoxDecoration(
                          color: i == m.barras!.length - 1 ? AppColors.violet : AppColors.border,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),
                  if (i < m.barras!.length - 1) const SizedBox(width: 8),
                ],
              ]),
            ),
            const SizedBox(height: 10),
            Text('Sep · Oct · Nov · Dic',
                style: AppText.body(12, color: AppColors.textMuted)),
          ],
          if (m.opciones != null) ...[
            const SizedBox(height: 10),
            Row(children: [
              Pill(m.opciones![0], bg: AppColors.violet, fg: AppColors.bg, height: 32, bold: true),
              const SizedBox(width: 8),
              Pill(m.opciones![1], bg: AppColors.track, height: 32),
            ]),
          ],
        ]),
      ),
    );
  }
}
