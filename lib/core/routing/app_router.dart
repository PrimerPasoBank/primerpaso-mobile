import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../api/backend.dart';
import '../../features/auth/view/bienvenida_view.dart';
import '../../features/auth/view/codigo_view.dart';
import '../../features/auth/view/ingreso_view.dart';
import '../../features/auth/view/pin_view.dart';
import '../../features/auth/view/registro_view.dart';
import '../../features/home/view/home_view.dart';
import '../../features/accounts/view/anadir_view.dart';
import '../../features/accounts/view/cambio_view.dart';
import '../../features/accounts/view/cuenta_view.dart';
import '../../features/accounts/view/movimiento_view.dart';
import '../../features/cards/view/tarjeta_view.dart';
import '../../features/payments/view/cobrar_view.dart';
import '../../features/payments/view/envio_ok_view.dart';
import '../../features/payments/view/enviar_view.dart';
import '../../features/insights/view/analisis_view.dart';
import '../../features/insights/view/inversiones_view.dart';
import '../../features/insights/view/meta_view.dart';
import '../../features/assistant/view/asistente_view.dart';
import '../../features/notifications/view/notificaciones_view.dart';
import '../../features/profile/view/ajustes_view.dart';
import '../../features/profile/view/perfil_view.dart';
import '../../features/loans/model/simulacion.dart';
import '../../features/loans/view/mi_prestamo_view.dart';
import '../../features/loans/view/prestamo_ok_view.dart';
import '../../features/loans/view/prestamo_revisar_view.dart';
import '../../features/loans/view/prestamo_sim_view.dart';
import '../../features/loans/view/prestamos_view.dart';
import '../../features/auth/view/codigo_error_view.dart';
import '../../features/auth/view/pin_bloqueado_view.dart';
import '../../features/loans/view/prestamo_rechazado_view.dart';
import '../../features/payments/view/enviando_view.dart';
import '../../features/payments/view/envio_saldo_view.dart';
import '../../features/states/view/cargando_view.dart';
import '../../features/states/view/sin_conexion_view.dart';
import 'routes.dart';

/// Sin transición entre pantallas, como en el prototipo.
Page<void> _page(Widget child) => NoTransitionPage<void>(child: child);

GoRoute _r(String path, Widget Function() build) =>
    GoRoute(path: path, pageBuilder: (_, _) => _page(build()));

GoRouter crearRouter(Backend backend) => GoRouter(
  initialLocation: Routes.bienvenida,
  refreshListenable: backend,
  redirect: (_, state) {
    final ruta = state.matchedLocation;
    if (backend.restaurando) {
      return ruta == Routes.cargando ? null : Routes.cargando;
    }
    final publica = {
      Routes.bienvenida,
      Routes.ingreso,
      Routes.registro,
      Routes.codigo,
    }.contains(ruta);
    if (backend.usuario != null &&
        (publica || ruta == Routes.cargando || ruta == Routes.pin)) {
      return Routes.home;
    }
    if (backend.usuario == null && !publica) return Routes.bienvenida;
    if (ruta == Routes.codigo &&
        state.extra is! ({String email, bool registro})) {
      return Routes.ingreso;
    }
    return null;
  },
  routes: [
    _r(Routes.bienvenida, () => const BienvenidaView()),
    _r(Routes.ingreso, () => const IngresoView()),
    _r(Routes.registro, () => const RegistroView()),
    GoRoute(
      path: Routes.codigo,
      pageBuilder: (_, state) {
        final destino = state.extra as ({String email, bool registro});
        return _page(
          CodigoView(email: destino.email, registro: destino.registro),
        );
      },
    ),
    _r(Routes.pin, () => const PinView()),
    _r(Routes.home, () => const HomeView()),
    _r(Routes.cuenta, () => const CuentaView()),
    _r(Routes.movimiento, () => const MovimientoView()),
    _r(Routes.anadir, () => const AnadirView()),
    _r(Routes.cambio, () => const CambioView()),
    _r(Routes.enviar, () => const EnviarView()),
    _r(Routes.envioOk, () => const EnvioOkView()),
    _r(Routes.cobrar, () => const CobrarView()),
    _r(Routes.tarjeta, () => const TarjetaView()),
    _r(Routes.analisis, () => const AnalisisView()),
    _r(Routes.meta, () => const MetaView()),
    _r(Routes.inversiones, () => const InversionesView()),
    _r(Routes.asistente, () => const AsistenteView()),
    _r(Routes.notificaciones, () => const NotificacionesView()),
    _r(Routes.perfil, () => const PerfilView()),
    _r(Routes.ajustes, () => const AjustesView()),
    _r(Routes.prestamos, () => const PrestamosView()),
    _r(Routes.prestamoSim, () => const PrestamoSimView()),
    GoRoute(
      path: Routes.prestamoRevisar,
      pageBuilder: (_, state) => _page(
        PrestamoRevisarView(simulacion: state.extra as SimulacionPrestamo?),
      ),
    ),
    GoRoute(
      path: Routes.prestamoOk,
      pageBuilder: (_, state) =>
          _page(PrestamoOkView(simulacion: state.extra as SimulacionPrestamo?)),
    ),
    _r(Routes.miPrestamo, () => const MiPrestamoView()),
    // Estados y validaciones (PENDIENTE: disparadores reales en cada flujo).
    _r(Routes.cargando, () => const CargandoView()),
    _r(Routes.sinConexion, () => const SinConexionView()),
    _r(Routes.enviando, () => const EnviandoView()),
    _r(Routes.envioSaldo, () => const EnvioSaldoView()),
    _r(Routes.codigoError, () => const CodigoErrorView()),
    _r(Routes.pinBloqueado, () => const PinBloqueadoView()),
    _r(Routes.prestamoRechazado, () => const PrestamoRechazadoView()),
  ],
);
