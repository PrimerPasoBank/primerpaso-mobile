import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/view/bienvenida_view.dart';
import '../../features/auth/view/codigo_view.dart';
import '../../features/auth/view/pin_view.dart';
import '../../features/auth/view/registro_view.dart';
import '../../features/home/view/home_view.dart';
import 'routes.dart';

/// Sin transición entre pantallas, como en el prototipo.
Page<void> _page(Widget child) => NoTransitionPage<void>(child: child);

GoRoute _r(String path, Widget Function() build) =>
    GoRoute(path: path, pageBuilder: (_, _) => _page(build()));

final appRouter = GoRouter(
  // PENDIENTE: regla de arranque real (sin sesión → bienvenida, con sesión → PIN).
  initialLocation: Routes.bienvenida,
  routes: [
    _r(Routes.bienvenida, () => const BienvenidaView()),
    _r(Routes.registro, () => const RegistroView()),
    _r(Routes.codigo, () => const CodigoView()),
    _r(Routes.pin, () => const PinView()),
    _r(Routes.home, () => const HomeView()),
  ],
);
