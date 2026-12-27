import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'widgets.dart';

/// Campo de texto con etiqueta superior (alto 52, radio 16).
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.keyboardType,
    this.prefix,
    this.height = 52,
    this.radius = 16,
    this.onChanged,
    this.errorText,
    this.obscureText = false,
  });
  final String? errorText;
  final bool obscureText;
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? prefix;
  final double height, radius;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final field = SizedBox(
      height: height,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        onChanged: onChanged,
        style: AppText.body(15),
        cursorColor: AppColors.accent,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppText.body(15, color: AppColors.textMuted),
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: errorText == null ? AppColors.border : AppColors.danger,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: BorderSide(
              color: errorText == null ? AppColors.accent : AppColors.danger,
            ),
          ),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.body(13, color: AppColors.textMuted)),
        const SizedBox(height: 6),
        if (prefix == null)
          field
        else
          Row(
            children: [
              Container(
                height: height,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(radius),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(prefix!, style: AppText.body(15)),
              ),
              const SizedBox(width: 8),
              Expanded(child: field),
            ],
          ),
        if (errorText != null) ErrorLine(errorText!),
      ],
    );
  }
}

/// Casilla con texto (color de acento).
class AppCheck extends StatelessWidget {
  const AppCheck({
    super.key,
    required this.value,
    required this.onChanged,
    required this.child,
  });
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget child;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 20,
        height: 20,
        child: Checkbox(
          value: value,
          activeColor: AppColors.accent,
          checkColor: AppColors.bg,
          side: const BorderSide(color: AppColors.border, width: 1.5),
          onChanged: (v) => onChanged(v ?? false),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(child: child),
    ],
  );
}

/// Casilla de un dígito para códigos (48×60).
class DigitBox extends StatelessWidget {
  const DigitBox({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.index,
  });
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final int index;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 48,
    height: 60,
    child: Semantics(
      label: 'Dígito ${index + 1}',
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(1),
        ],
        onChanged: onChanged,
        style: AppText.body(24),
        cursorColor: AppColors.accent,
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.accent, width: 2),
          ),
        ),
      ),
    ),
  );
}
