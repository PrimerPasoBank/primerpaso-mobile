import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Tipografías: Space Grotesk para títulos e importes, Inter para el resto.
class AppText {
  AppText._();

  static TextStyle display(double size,
          {FontWeight weight = FontWeight.w600,
          double spacing = 0,
          double? height,
          Color color = AppColors.text}) =>
      GoogleFonts.spaceGrotesk(
          fontSize: size,
          fontWeight: weight,
          letterSpacing: spacing,
          height: height,
          color: color);

  static TextStyle body(double size,
          {FontWeight weight = FontWeight.w400,
          double? height,
          Color color = AppColors.text}) =>
      GoogleFonts.inter(
          fontSize: size, fontWeight: weight, height: height, color: color);
}
