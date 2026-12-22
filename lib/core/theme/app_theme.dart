import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          surface: AppColors.surface,
          error: AppColors.danger,
        ),
        textTheme: TextTheme(bodyMedium: AppText.body(14)),
        splashFactory: NoSplash.splashFactory,
      );
}

/// Medidas recurrentes (sección 4.3).
class Dim {
  Dim._();
  static const pad = 20.0;
  static const topBar = 44.0;
  static const button = 56.0;
  static const nav = 84.0;
  static const cardRadius = 22.0;
}
