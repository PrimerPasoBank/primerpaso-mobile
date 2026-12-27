import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/api/backend.dart';
import '../../../core/format/money.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/widgets.dart';
import '../model/movimiento.dart';
import 'movimiento_tile.dart';

class CuentaView extends StatefulWidget {
  const CuentaView({super.key, this.inicio = false});
  final bool inicio;

  @override
  State<CuentaView> createState() => _CuentaViewState();
}

class _CuentaViewState extends State<CuentaView> {
  late Future<Map<String, dynamic>> _datos;
  final _historial = <Map<String, dynamic>>[];
  bool _hayMas = false, _cargandoPagina = false;
  String? _errorPagina;

  @override
  void initState() {
    super.initState();
    _datos = _consultar();
  }

  Future<Map<String, dynamic>> _consultar() async {
    final backend = context.read<Backend>();
    if (backend.usuario?['wallet'] == null) return {};
    final resumen = await backend.consultar('/api/cuenta/resumen');
    if (!widget.inicio) {
      final pagina = await backend.consultar('/api/movimientos');
      _historial
        ..clear()
        ..addAll((pagina['movimientos'] as List).cast<Map<String, dynamic>>());
      _hayMas = pagina['hayMas'] == true;
    }
    return resumen;
  }

  Future<void> _cargarMas() async {
    final id = _historial.last['id'] as String;
    final backend = context.read<Backend>();
    setState(() {
      _cargandoPagina = true;
      _errorPagina = null;
    });
    try {
      final pagina = await backend.consultar(
        '/api/movimientos?antesDe=${Uri.encodeQueryComponent(id)}',
      );
      if (!mounted) return;
      setState(() {
        _historial.addAll(
          (pagina['movimientos'] as List).cast<Map<String, dynamic>>(),
        );
        _hayMas = pagina['hayMas'] == true;
      });
    } on ErrorBackend catch (error) {
      if (mounted) setState(() => _errorPagina = error.mensaje);
    } finally {
      if (mounted) setState(() => _cargandoPagina = false);
    }
  }

  Movimiento _movimiento(Map<String, dynamic> datos) {
    final nombre = datos['titulo'] as String;
    final fecha = DateTime.tryParse(datos['fecha'] as String)?.toLocal();
    final dia = fecha == null
        ? ''
        : '${fecha.day}/${fecha.month}/${fecha.year}';
    return Movimiento(
      inicial: nombre.isEmpty ? '•' : nombre.characters.first,
      nombre: nombre,
      detalle: [
        dia,
        if (datos['nota'] case final String nota) nota,
      ].where((parte) => parte.isNotEmpty).join(' · '),
      monto: double.parse(datos['stroops'] as String) / 10000000,
    );
  }

  @override
  Widget build(BuildContext context) => AppScreen(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TopBar(
          title: widget.inicio ? 'PrimerPaso' : 'Movimientos',
          onBack: widget.inicio ? null : () => context.go(Routes.home),
          trailing: widget.inicio
              ? CircleIconButton(
                  icon: Icons.person_outline,
                  label: 'Perfil',
                  onTap: () => context.go(Routes.perfil),
                )
              : null,
        ),
        const SizedBox(height: 22),
        FutureBuilder(
          future: _datos,
          builder: (context, estado) {
            if (estado.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final error = estado.error;
            if (error != null) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ErrorLine(
                    error is ErrorBackend
                        ? error.mensaje
                        : 'No pudimos consultar tu cuenta.',
                  ),
                  TextButton(
                    onPressed: () => setState(() => _datos = _consultar()),
                    child: const Text('Volver a intentar'),
                  ),
                ],
              );
            }
            final resumen = estado.data!;
            if (resumen.isEmpty) {
              return const Text(
                'Completa la activación de tu cuenta en la web de PrimerPaso para consultar el saldo y los movimientos.',
              );
            }
            final balance = double.parse(resumen['saldo'] as String) / 10000000;
            final movimientos = widget.inicio
                ? (resumen['movimientos'] as List).cast<Map<String, dynamic>>()
                : _historial;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Saldo disponible',
                        style: AppText.body(14, color: AppColors.textMuted),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${formatMoney(balance)} USDC',
                        style: AppText.display(34),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                if (widget.inicio)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Últimos movimientos',
                          style: AppText.display(18),
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(Routes.cuenta),
                        child: const Text('Ver todos'),
                      ),
                    ],
                  ),
                if (movimientos.isEmpty)
                  const Text('Aún no tienes movimientos.'),
                for (final mov in movimientos) MovimientoTile(_movimiento(mov)),
                if (_errorPagina case final mensaje?) ErrorLine(mensaje),
                if (!widget.inicio && _hayMas && _historial.isNotEmpty)
                  TextButton(
                    onPressed: _cargandoPagina ? null : _cargarMas,
                    child: Text(_cargandoPagina ? 'Cargando…' : 'Ver más'),
                  ),
              ],
            );
          },
        ),
      ],
    ),
  );
}
