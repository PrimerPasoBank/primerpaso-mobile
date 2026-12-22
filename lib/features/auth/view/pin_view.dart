import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../viewmodel/pin_viewmodel.dart';

class PinView extends StatelessWidget {
  const PinView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PinViewModel(),
      child: Consumer<PinViewModel>(
        builder: (context, vm, _) => Scaffold(
          backgroundColor: AppColors.bg,
          body: SafeArea(
            child: Column(children: [
              const SizedBox(height: 70),
              const Avatar('AM', size: 72),
              const SizedBox(height: 14),
              Text('Hola de nuevo, Ana', style: AppText.display(26)),
              const SizedBox(height: 14),
              Text('Ingresa tu PIN de 4 dígitos',
                  style: AppText.body(15, color: AppColors.textMuted)),
              const SizedBox(height: 28),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (var i = 0; i < PinViewModel.longitud; i++)
                  Container(
                    width: 16,
                    height: 16,
                    margin: const EdgeInsets.symmetric(horizontal: 9),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < vm.cantidad ? AppColors.accent : Colors.transparent,
                      border: Border.all(
                          color: vm.bloqueado || vm.hayError
                              ? AppColors.danger
                              : AppColors.accent,
                          width: 2),
                    ),
                  ),
              ]),
              const SizedBox(height: 14),
              SizedBox(
                height: 36,
                child: vm.completo
                    ? GestureDetector(
                        onTap: () => context.go(Routes.home),
                        child: Container(
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                              color: AppColors.accentSoft,
                              borderRadius: BorderRadius.circular(18)),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            Text('Entrar',
                                style: AppText.body(13,
                                    weight: FontWeight.w600, color: AppColors.accent)),
                            const Icon(Icons.chevron_right_rounded,
                                size: 16, color: AppColors.accent),
                          ]),
                        ),
                      )
                    : vm.bloqueado
                        ? GestureDetector(
                            onTap: () => context.go(Routes.pinBloqueado),
                            child: Row(mainAxisSize: MainAxisSize.min, children: [
                              Text('Cuenta bloqueada · ver qué hacer',
                                  style: AppText.body(13,
                                      weight: FontWeight.w600, color: AppColors.danger)),
                              const Icon(Icons.chevron_right_rounded,
                                  size: 16, color: AppColors.danger),
                            ]),
                          )
                        : vm.hayError
                            ? Semantics(
                                liveRegion: true,
                                child: Text(vm.error,
                                    style: AppText.body(13, color: AppColors.danger)),
                              )
                            : null,
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: _Teclado(vm: vm),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => context.go(Routes.codigo),
                child: Text('¿Olvidaste tu PIN?',
                    style: AppText.body(14, color: AppColors.accent)),
              ),
              const SizedBox(height: 36),
            ]),
          ),
        ),
      ),
    );
  }
}

class _Teclado extends StatelessWidget {
  const _Teclado({required this.vm});
  final PinViewModel vm;

  Widget _key(Widget child, VoidCallback? onTap, {bool filled = true}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          height: 64,
          decoration: BoxDecoration(
              color: filled ? AppColors.surface : Colors.transparent,
              borderRadius: BorderRadius.circular(32)),
          alignment: Alignment.center,
          child: child,
        ),
      );

  Widget _num(int n) => _key(
      Text('$n', style: AppText.display(26, weight: FontWeight.w500)),
      () => vm.agregar(n));

  @override
  Widget build(BuildContext context) {
    final rows = <List<Widget>>[
      for (var r = 0; r < 3; r++) [for (var c = 1; c <= 3; c++) _num(r * 3 + c)],
      [
        _key(const Icon(Icons.face_unlock_outlined, size: 26, color: AppColors.accent),
            () => context.go(Routes.home), filled: false),
        _num(0),
        _key(const Icon(Icons.backspace_outlined, size: 24, color: AppColors.text),
            vm.borrar, filled: false),
      ],
    ];
    return Column(children: [
      for (final row in rows) ...[
        Row(children: [
          for (var i = 0; i < 3; i++) ...[
            Expanded(child: row[i]),
            if (i < 2) const SizedBox(width: 24),
          ],
        ]),
        const SizedBox(height: 16),
      ],
    ]);
  }
}
