import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';

/// Contenedor de pantalla: fondo, padding 20 y, opcionalmente, botón
/// inferior fijo y barra de navegación.
class AppScreen extends StatelessWidget {
  const AppScreen({
    super.key,
    required this.child,
    this.bottom,
    this.nav,
    this.padTop = 20,
    this.scrollable = true,
  });

  final Widget child;
  final Widget? bottom;
  final Widget? nav;
  final double padTop;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final body = Padding(
      padding: EdgeInsets.fromLTRB(Dim.pad, padTop, Dim.pad, 16),
      child: child,
    );
    return Scaffold(
      backgroundColor: AppColors.bg,
      bottomNavigationBar: nav,
      body: SafeArea(
        bottom: nav == null,
        child: Column(
          children: [
            Expanded(
              child: scrollable ? SingleChildScrollView(child: body) : body,
            ),
            if (bottom != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(Dim.pad, 8, Dim.pad, 20),
                child: bottom,
              ),
          ],
        ),
      ),
    );
  }
}

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.label,
    this.bg = AppColors.surfaceAlt,
    this.fg = AppColors.text,
    this.size = 44,
  });
  final IconData icon;
  final VoidCallback? onTap;
  final String? label;
  final Color bg, fg;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Icon(icon, size: 20, color: fg),
          ),
        ),
      );
}

/// Cabecera con botón Volver, título y acción opcional.
class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.title, this.onBack, this.trailing});
  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: Dim.topBar,
        child: Row(children: [
          if (onBack != null) ...[
            CircleIconButton(
                icon: Icons.chevron_left_rounded, onTap: onBack, label: 'Volver'),
            const SizedBox(width: 12),
          ],
          Expanded(child: Text(title, style: AppText.display(onBack != null ? 22 : 26))),
          ?trailing,
        ]),
      );
}

enum BtnKind { primary, secondary }

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key,
      required this.label,
      required this.onTap,
      this.kind = BtnKind.primary,
      this.icon,
      this.color});
  final String label;
  final VoidCallback? onTap;
  final BtnKind kind;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final primary = kind == BtnKind.primary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: Dim.button,
        width: double.infinity,
        decoration: BoxDecoration(
          color: primary ? (color ?? AppColors.accent) : AppColors.surfaceAlt,
          borderRadius: BorderRadius.circular(28),
        ),
        alignment: Alignment.center,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: primary ? AppColors.bg : AppColors.text),
            const SizedBox(width: 8),
          ],
          Text(label,
              style: AppText.body(16,
                  weight: FontWeight.w600,
                  color: primary ? AppColors.bg : AppColors.text)),
        ]),
      ),
    );
  }
}

/// Chip / botón pequeño (alto 36, radio 18).
class Pill extends StatelessWidget {
  const Pill(this.label,
      {super.key,
      this.onTap,
      this.selected = false,
      this.bg = AppColors.surfaceAlt,
      this.fg = AppColors.text,
      this.height = 36,
      this.outlined = false,
      this.bold = false,
      this.icon});
  final String label;
  final VoidCallback? onTap;
  final bool selected, outlined, bold;
  final Color bg, fg;
  final double height;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final b = selected ? AppColors.text : (outlined ? Colors.transparent : bg);
    final f = selected ? AppColors.bg : fg;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: b,
          borderRadius: BorderRadius.circular(height / 2),
          border: outlined && !selected ? Border.all(color: AppColors.border) : null,
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 16, color: f), const SizedBox(width: 6)],
          Text(label,
              style: AppText.body(13,
                  weight: selected || bold ? FontWeight.w600 : FontWeight.w400,
                  color: f)),
        ]),
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  const AppCard(
      {super.key,
      required this.child,
      this.color = AppColors.surface,
      this.padding = const EdgeInsets.all(16),
      this.radius = Dim.cardRadius,
      this.onTap});
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: padding,
          decoration:
              BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
          child: child,
        ),
      );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.action, this.onAction});
  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(child: Text(title, style: AppText.display(18))),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(action!,
                  style: AppText.body(13, color: AppColors.accent)),
            ),
        ],
      );
}

class IconTile extends StatelessWidget {
  const IconTile(this.icon,
      {super.key,
      this.bg = AppColors.surfaceAlt,
      this.fg = AppColors.text,
      this.size = 40,
      this.radius = 14});
  final IconData icon;
  final Color bg, fg;
  final double size, radius;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(radius)),
        child: Icon(icon, size: size * 0.45, color: fg),
      );
}

class Avatar extends StatelessWidget {
  const Avatar(this.initials,
      {super.key,
      this.size = 44,
      this.bg = AppColors.violet,
      this.fg = AppColors.bg,
      this.ring = false});
  final String initials;
  final double size;
  final Color bg, fg;
  final bool ring;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          boxShadow: ring
              ? const [
                  BoxShadow(color: AppColors.bg, spreadRadius: 2),
                  BoxShadow(color: AppColors.accent, spreadRadius: 4),
                ]
              : null,
        ),
        child: Text(initials,
            style: AppText.body(size * 0.34, weight: FontWeight.w600, color: fg)),
      );
}

/// Fila de lista con ícono/inicial, título, subtítulo y valor.
class ListRow extends StatelessWidget {
  const ListRow(
      {super.key,
      required this.title,
      this.subtitle,
      this.leading,
      this.trailing,
      this.onTap,
      this.minHeight = 58,
      this.chevron = false});
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final double minHeight;
  final bool chevron;

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(minHeight: minHeight),
          decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.divider))),
          child: Row(children: [
            if (leading != null) ...[leading!, const SizedBox(width: 12)],
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: AppText.body(14, weight: FontWeight.w500)),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!,
                        style: AppText.body(12, height: 1.35, color: AppColors.textMuted)),
                  ],
                ]),
              ),
            ),
            ?trailing,
            if (chevron)
              const Icon(Icons.chevron_right_rounded,
                  size: 20, color: AppColors.textMuted),
          ]),
        ),
      );
}

class SwitchRow extends StatelessWidget {
  const SwitchRow(
      {super.key,
      required this.title,
      required this.description,
      required this.value,
      required this.onChanged,
      this.color = AppColors.accent});
  final String title, description;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color color;

  @override
  Widget build(BuildContext context) => ListRow(
        title: title,
        subtitle: description,
        trailing: Semantics(
          label: title,
          toggled: value,
          child: GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 48,
              height: 28,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: value ? color : AppColors.border,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                      color: AppColors.text, shape: BoxShape.circle)),
            ),
          ),
        ),
      );
}

/// Tabla de pares etiqueta / valor dentro de una tarjeta.
class InfoTable extends StatelessWidget {
  const InfoTable(this.rows, {super.key, this.vPad = 13});
  final List<(String, Widget)> rows;
  final double vPad;

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Column(children: [
          for (var i = 0; i < rows.length; i++)
            Container(
              padding: EdgeInsets.symmetric(vertical: vPad),
              decoration: BoxDecoration(
                  border: i < rows.length - 1
                      ? const Border(bottom: BorderSide(color: AppColors.divider))
                      : null),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(rows[i].$1,
                        style: AppText.body(14, color: AppColors.textMuted)),
                    const SizedBox(width: 12),
                    Flexible(child: rows[i].$2),
                  ]),
            ),
        ]),
      );
}

Widget infoText(String s,
        {Color color = AppColors.text, FontWeight w = FontWeight.w400}) =>
    Text(s, textAlign: TextAlign.right, style: AppText.body(14, color: color, weight: w));

/// Aviso violeta del asistente.
class TipCard extends StatelessWidget {
  const TipCard({super.key, required this.child, this.icon = Icons.auto_awesome, this.action});
  final Widget child;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) => AppCard(
        color: AppColors.violetSoft,
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          IconTile(icon, bg: AppColors.violet, fg: AppColors.bg, size: 32, radius: 10),
          const SizedBox(width: 12),
          Expanded(child: child),
          if (action != null) ...[const SizedBox(width: 8), action!],
        ]),
      );
}

class ProgressBar extends StatelessWidget {
  const ProgressBar(this.value,
      {super.key, this.color = AppColors.accent, this.height = 8});
  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(height / 2),
        child: Container(
          height: height,
          color: AppColors.track,
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
              widthFactor: value.clamp(0, 1), child: Container(color: color)),
        ),
      );
}

/// Texto con partes en negrita: `rich('Gastaste ', b: '18% menos')`.
Widget rich(List<(String, bool)> parts, {double size = 14, Color color = AppColors.text}) =>
    Text.rich(TextSpan(
      children: [
        for (final p in parts)
          TextSpan(
              text: p.$1,
              style: AppText.body(size,
                  weight: p.$2 ? FontWeight.w600 : FontWeight.w400,
                  height: 1.4,
                  color: color)),
      ],
    ));

class SuccessBadge extends StatelessWidget {
  const SuccessBadge({super.key});
  @override
  Widget build(BuildContext context) => Container(
        width: 112,
        height: 112,
        decoration: const BoxDecoration(color: AppColors.accentSoft, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Container(
          width: 76,
          height: 76,
          decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
          child: const Icon(Icons.check_rounded, size: 40, color: AppColors.bg),
        ),
      );
}

/// Mensaje de error de validación (ícono + texto, color de peligro).
class ErrorLine extends StatelessWidget {
  const ErrorLine(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Semantics(
          liveRegion: true,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.error_outline_rounded, size: 14, color: AppColors.danger),
            const SizedBox(width: 6),
            Expanded(child: Text(text, style: AppText.body(12, color: AppColors.danger))),
          ]),
        ),
      );
}

/// Placeholder pulsante de carga (skeleton).
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.width, required this.height, this.radius = 8});
  final double? width;
  final double height, radius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respeta "reducir movimiento": sin animación si el sistema lo pide.
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
    } else if (!_started) {
      _c.repeat(reverse: true);
      _started = true;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (_, _) => Opacity(
          opacity: 1 - 0.55 * _c.value,
          child: Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
                color: AppColors.skeleton,
                borderRadius: BorderRadius.circular(widget.radius)),
          ),
        ),
      );
}

/// Círculo grande con ícono para pantallas de estado (éxito, error, etc.).
class StatusIcon extends StatelessWidget {
  const StatusIcon(this.icon, {super.key, this.bg = AppColors.dangerSoft, this.fg = AppColors.danger});
  final IconData icon;
  final Color bg, fg;

  @override
  Widget build(BuildContext context) => Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        child: Icon(icon, size: 44, color: fg),
      );
}
