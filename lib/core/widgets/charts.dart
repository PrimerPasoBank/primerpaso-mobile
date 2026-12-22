import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Línea de tendencia. [puntos] van en el espacio del viewBox original
/// (ancho [vbW], alto [vbH]) y se escalan al ancho disponible.
class LineChart extends StatelessWidget {
  const LineChart({super.key, required this.puntos, required this.vbW, required this.vbH, required this.altura, this.color = AppColors.accent});
  final List<Offset> puntos;
  final double vbW, vbH, altura;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: altura,
        width: double.infinity,
        child: CustomPaint(painter: _LinePainter(puntos, vbW, vbH, color)),
      );
}

class _LinePainter extends CustomPainter {
  _LinePainter(this.pts, this.vbW, this.vbH, this.color);
  final List<Offset> pts;
  final double vbW, vbH;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / vbW, sy = size.height / vbH;
    final path = Path();
    for (var i = 0; i < pts.length; i++) {
      final p = Offset(pts[i].dx * sx, pts[i].dy * sy);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round);
  }

  @override
  bool shouldRepaint(_LinePainter old) => old.pts != pts || old.color != color;
}

/// Anillo de progreso (pista [AppColors.track], trazo 16, inicia arriba).
class RingProgress extends StatelessWidget {
  const RingProgress({super.key, required this.value, this.size = 200, this.color = AppColors.violet, this.child});
  final double value, size;
  final Color color;
  final Widget? child;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _RingPainter(value, color), child: Center(child: child)),
      );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.color);
  final double value;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(center: size.center(Offset.zero), radius: size.width * 0.4);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, p..color = AppColors.track);
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * value, false, p..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.value != value || old.color != color;
}
