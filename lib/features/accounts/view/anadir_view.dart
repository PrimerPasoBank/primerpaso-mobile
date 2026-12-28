import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/format/money.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/anadir_viewmodel.dart';

class AnadirView extends StatelessWidget {
  const AnadirView({super.key});

  static const _iconos = [
    Icons.account_balance_outlined,
    Icons.qr_code_2_rounded,
    Icons.credit_card_outlined,
    Icons.payments_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AnadirViewModel(),
      child: Consumer<AnadirViewModel>(
        builder: (context, vm, _) => AppScreen(
          bottom: vm.valido
              ? PrimaryButton(label: vm.textoBoton, onTap: () => context.go(Routes.cuenta))
              : const PrimaryButton(label: 'Revisa el monto', onTap: null, kind: BtnKind.secondary),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TopBar(title: 'Añadir dinero', onBack: () => context.go(Routes.home)),
            const SizedBox(height: 22),
            Center(
              child: Column(children: [
                Text('Monto', style: AppText.body(13, color: AppColors.textMuted)),
                const SizedBox(height: 10),
                Text(formatWhole(vm.monto),
                    style: AppText.display(60,
                        spacing: -2,
                        height: 1,
                        color: vm.valido ? AppColors.text : AppColors.danger)),
                if (vm.error != null) ErrorLine(vm.error!),
                const SizedBox(height: 10),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Pill(r'+$50', height: 32, onTap: () => vm.sumar(50)),
                  const SizedBox(width: 8),
                  Pill(r'+$100', height: 32, onTap: () => vm.sumar(100)),
                  const SizedBox(width: 8),
                  Pill(r'+$500', height: 32, onTap: () => vm.sumar(500)),
                  const SizedBox(width: 8),
                  Pill('Borrar', height: 32, onTap: vm.borrar),
                ]),
              ]),
            ),
            const SizedBox(height: 24),
            Text('¿Cómo quieres añadirlo?', style: AppText.display(18)),
            const SizedBox(height: 10),
            for (var i = 0; i < AnadirViewModel.metodos.length; i++) ...[
              _Metodo(
                icon: _iconos[i],
                m: AnadirViewModel.metodos[i],
                activo: i == vm.seleccionado,
                onTap: () => vm.seleccionar(i),
              ),
              const SizedBox(height: 8),
            ],
          ]),
        ),
      ),
    );
  }
}

class _Metodo extends StatelessWidget {
  const _Metodo({required this.icon, required this.m, required this.activo, required this.onTap});
  final IconData icon;
  final MetodoDeposito m;
  final bool activo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: activo ? AppColors.accent : AppColors.border),
          ),
          child: Row(children: [
            IconTile(icon),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m.nombre, style: AppText.body(14, weight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(m.detalle, style: AppText.body(12, color: AppColors.textMuted)),
              ]),
            ),
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: activo ? AppColors.accent : AppColors.border, width: 2)),
              child: activo
                  ? Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                          color: AppColors.accent, shape: BoxShape.circle))
                  : null,
            ),
          ]),
        ),
      );
}
