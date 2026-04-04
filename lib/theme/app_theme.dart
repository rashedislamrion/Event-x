import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF2979FF);
  static const Color secondaryBlue = Color(0xFF1E88E5);
  static const Color backgroundStart = Color(0xFF0A0A0A);
  static const Color backgroundEnd = Color(0xFF121212);
  static const Color cardGrey = Color(0xFF1A1A1A);
  static const Color borderGrey = Color(0xFF2A2A2A);
  static const Color textGrey = Color(0xFF9E9E9E);
  static const Color dividerGrey = Color(0xFF2A2A2A);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryBlue, secondaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [backgroundStart, backgroundEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppTypography {
  static final String? fontFamily = GoogleFonts.inter().fontFamily;

  static TextStyle title({Color color = Colors.white, double size = 24}) =>
      TextStyle(
        fontFamily: fontFamily,
        color: color,
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      );

  static TextStyle subtitle({Color color = Colors.white, double size = 18}) =>
      TextStyle(
        fontFamily: fontFamily,
        color: color,
        fontSize: size,
        fontWeight: FontWeight.w600,
      );

  static TextStyle body({Color color = Colors.white, double size = 14}) =>
      TextStyle(
        fontFamily: fontFamily,
        color: color,
        fontSize: size,
        fontWeight: FontWeight.w400,
        height: 1.4,
      );

  static TextStyle label({
    Color color = AppColors.textGrey,
    double size = 12,
  }) => TextStyle(
    fontFamily: fontFamily,
    color: color,
    fontSize: size,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
  );
}

class AppDecoration {
  static BoxDecoration glassCard({double borderRadius = 16}) => BoxDecoration(
    color: Colors.white.withValues(alpha: 0.05),
    borderRadius: BorderRadius.circular(borderRadius),
    border: Border.all(color: Colors.white.withValues(alpha: 0.08), width: 1),
  );

  static List<BoxShadow> blueGlow = [
    BoxShadow(
      color: AppColors.primaryBlue.withValues(alpha: 0.2),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
}
