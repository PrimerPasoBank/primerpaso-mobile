import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/fields.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/enviar_viewmodel.dart';

class EnviarView extends StatelessWidget {
  const EnviarView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EnviarViewModel(),
      child: Consumer<EnviarViewModel>(
        builder: (context, vm, _) => AppScreen(
          nav: const AppBottomNav(current: Routes.enviar),
          bottom: PrimaryButton(label: vm.textoBoton, onTap: () => context.go(Routes.enviando)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(
              title: 'Enviar dinero',
              onBack: () => context.go(Routes.home),
              trailing: Pill('Cobrar', onTap: () => context.go(Routes.cobrar)),
            ),
            const SizedBox(height: 20),
            Row(children: [
              for (var i = 0; i < EnviarViewModel.contactos.length; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: GestureDetector(
                    onTap: () => vm.seleccionar(i),
                    child: SizedBox(
                      width: 56,
                      child: Column(children: [
                        Avatar(EnviarViewModel.contactos[i].iniciales,
                            size: 52,
                            bg: Color(EnviarViewModel.contactos[i].colorValue),
                            ring: i == vm.seleccionado),
                        const SizedBox(height: 6),
                        Text(EnviarViewModel.contactos[i].nombre,
                            style: AppText.body(12)),
                      ]),
                    ),
                  ),
                ),
              // PENDIENTE: flujo "Nuevo" contacto.
              const SizedBox(
                width: 56,
                child: Column(children: [
                  Avatar('+', size: 52, bg: AppColors.track, fg: AppColors.text),
                  SizedBox(height: 6),
                  Text('Nuevo', style: TextStyle(fontSize: 12)),
                ]),
              ),
            ]),
            const SizedBox(height: 20),
            AppCard(
              radius: 16,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(children: [
                const IconTile(Icons.check_rounded,
                    bg: AppColors.accentSoft, fg: AppColors.accent, size: 28, radius: 14),
                const SizedBox(width: 10),
                Expanded(
                  child: rich([
                    ('Titular verificado: ', false),
                    ('Lucía Rojas', true),
                    (' · cuenta en Banco Unión, termina 4821', false),
                  ], size: 13),
                ),
              ]),
            ),
            const SizedBox(height: 22),
            Center(
              child: Column(children: [
                Text('Tú envías', style: AppText.body(13, color: AppColors.textMuted)),
                const SizedBox(height: 10),
                Text(vm.importe, style: AppText.display(64, spacing: -2, height: 1)),
                const SizedBox(height: 10),
                const Pill(r'USD · saldo $8.210', outlined: true, height: 32),
              ]),
            ),
            const SizedBox(height: 22),
            AppCard(
              child: Column(children: [
                _Fila('Lucía recibe', Text(vm.recibe, style: AppText.body(14, weight: FontWeight.w600))),
                _Fila('Tipo de cambio', Text('1 USD = 6,91 BOB', style: AppText.body(14))),
                _Fila('Comisión',
                    Text(r'$0,00',
                        style: AppText.body(14, weight: FontWeight.w600, color: AppColors.accent))),
                _Fila('Llega', Text('En segundos', style: AppText.body(14))),
              ]),
            ),
            const SizedBox(height: 14),
            const AppTextField(label: 'Concepto', hint: 'Cena del viernes', height: 44, radius: 14),
            const SizedBox(height: 14),
            const Wrap(spacing: 8, runSpacing: 8, children: [
              Pill('Dividir entre 4'),
              Pill('Programar'),
              Pill('Repetir mensual'),
            ]),
          ]),
        ),
      ),
    );
  }
}

class _Fila extends StatelessWidget {
  const _Fila(this.label, this.valor);
  final String label;
  final Widget valor;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label, style: AppText.body(14, color: AppColors.textMuted)),
          valor,
        ]),
      );
}
