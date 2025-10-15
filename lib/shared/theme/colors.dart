import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryBlue = Color(0xFF006AD7);
  static const Color lightBlue = Color(0xFF9AD9EA);
  static const Color darkBlue = Color(0xFF21277B);
  static const Color white = Color(0xFFFFFFFF);
  static const Color mediumBlue = Color(0xFF5F83B1);

  // Dark Theme Colors
  static const Color darkPrimaryBlue = Color(0xFF4D9DE0);
  static const Color darkLightBlue = Color(0xFF7BB3D1);
  static const Color darkDarkBlue = Color(0xFF3A4A8C);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCardBackground = Color(0xFF2A2A2A);

  // Text Colors
  static const Color textPrimary = Color(
    0xFF212121,
  ); // Dark grey for primary text
  static const Color textSecondary = Color(
    0xFF757575,
  ); // Medium grey for secondary text
  static const Color textHint = Color(0xFFBDBDBD); // Light grey for hints

  // Dark Text Colors
  static const Color darkTextPrimary = Color(
    0xFFE0E0E0,
  ); // Light grey for dark theme primary text
  static const Color darkTextSecondary = Color(
    0xFFB0B0B0,
  ); // Medium grey for dark theme secondary text
  static const Color darkTextHint = Color(
    0xFF808080,
  ); // Dark grey for dark theme hints

  // Semantic Colors (same for both themes)
  static const Color error = Color(0xFFD32F2F); // Red for errors
  static const Color success = Color(0xFF388E3C); // Green for success
  static const Color warning = Color(0xFFF57C00); // Orange for warnings
  static const Color info = Color(0xFF1976D2); // Blue for info

  // Material Color Swatches (for primary color variations)
  static const MaterialColor primarySwatch = MaterialColor(
    0xFF006AD7,
    <int, Color>{
      50: Color(0xFFE0F0FF),
      100: Color(0xFFB3D9FF),
      200: Color(0xFF80BFFF),
      300: Color(0xFF4DA6FF),
      400: Color(0xFF1A8CFF),
      500: Color(0xFF006AD7), // Primary
      600: Color(0xFF005AB3),
      700: Color(0xFF004A8F),
      800: Color(0xFF003A6B),
      900: Color(0xFF002A47),
    },
  );

  // Dark Material Color Swatches
  static const MaterialColor darkPrimarySwatch = MaterialColor(
    0xFF4D9DE0,
    <int, Color>{
      50: Color(0xFFE8F4FF),
      100: Color(0xFFC7E4FF),
      200: Color(0xFFA0D2FF),
      300: Color(0xFF79C0FF),
      400: Color(0xFF52AEFF),
      500: Color(0xFF4D9DE0), // Dark Primary
      600: Color(0xFF4585C8),
      700: Color(0xFF3D6DB0),
      800: Color(0xFF355598),
      900: Color(0xFF2D3D80),
    },
  );
}
