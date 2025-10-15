import 'package:flutter/material.dart';
import 'colors.dart';
import 'theme_constants.dart';

class DarkTheme {
  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: AppColors.darkPrimarySwatch,
      primaryColor: AppColors.darkPrimaryBlue,
      scaffoldBackgroundColor: AppColors.darkBackground,

      // Font Family
      fontFamily: ThemeConstants.primaryFontFamily,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 2,
        titleTextStyle: _getAppBarTitleStyle(),
        toolbarTextStyle: _getAppBarToolbarStyle(),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkPrimaryBlue,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: _getButtonTextStyle(),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(textStyle: _getTextButtonStyle()),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.darkPrimaryBlue),
          textStyle: _getOutlinedButtonStyle(),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.darkLightBlue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.darkPrimaryBlue, width: 2),
        ),
        labelStyle: _getInputLabelStyle(),
        hintStyle: _getInputHintStyle(),
        helperStyle: _getInputHelperStyle(),
        errorStyle: _getInputErrorStyle(),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),

      // Text Themes
      textTheme: _getTextTheme(),

      // SnackBar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkSurface,
        contentTextStyle: _getSnackBarContentStyle(),
        actionTextColor: AppColors.darkLightBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        behavior: SnackBarBehavior.floating,
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.darkCardBackground,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(8),
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: _getDialogTitleStyle(),
        contentTextStyle: _getDialogContentStyle(),
      ),

      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  // Text Style Helpers
  static TextStyle _getAppBarTitleStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeXl,
      fontWeight: FontWeight.w600,
      color: AppColors.darkTextPrimary,
      letterSpacing: ThemeConstants.letterSpacingTight,
    );
  }

  static TextStyle _getAppBarToolbarStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeBase,
      fontWeight: FontWeight.w500,
      color: AppColors.darkTextPrimary,
    );
  }

  static TextStyle _getButtonTextStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeBase,
      fontWeight: FontWeight.w600,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getTextButtonStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeBase,
      fontWeight: FontWeight.w500,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getOutlinedButtonStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeBase,
      fontWeight: FontWeight.w500,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getInputLabelStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeSm,
      fontWeight: FontWeight.w500,
      color: AppColors.darkTextSecondary,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getInputHintStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeBase,
      fontWeight: FontWeight.w400,
      color: AppColors.darkTextHint,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getInputHelperStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeXs,
      fontWeight: FontWeight.w400,
      color: AppColors.darkTextSecondary,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getInputErrorStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeXs,
      fontWeight: FontWeight.w400,
      color: AppColors.error,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextTheme _getTextTheme() {
    return TextTheme(
      // Display Styles
      displayLarge: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSize5xl,
        fontWeight: FontWeight.w700,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingTight,
        height: ThemeConstants.lineHeightTight,
      ),
      displayMedium: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSize4xl,
        fontWeight: FontWeight.w700,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingTight,
        height: ThemeConstants.lineHeightTight,
      ),
      displaySmall: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSize3xl,
        fontWeight: FontWeight.w600,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingTight,
        height: ThemeConstants.lineHeightTight,
      ),

      // Headline Styles
      headlineLarge: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSize2xl,
        fontWeight: FontWeight.w600,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingTight,
        height: ThemeConstants.lineHeightTight,
      ),
      headlineMedium: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeXl,
        fontWeight: FontWeight.w600,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingTight,
        height: ThemeConstants.lineHeightTight,
      ),
      headlineSmall: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeLg,
        fontWeight: FontWeight.w600,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingTight,
        height: ThemeConstants.lineHeightTight,
      ),

      // Title Styles
      titleLarge: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeLg,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightNormal,
      ),
      titleMedium: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeBase,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightNormal,
      ),
      titleSmall: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeSm,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightNormal,
      ),

      // Body Styles
      bodyLarge: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeBase,
        fontWeight: FontWeight.w400,
        color: AppColors.darkTextPrimary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightRelaxed,
      ),
      bodyMedium: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeSm,
        fontWeight: FontWeight.w400,
        color: AppColors.darkTextSecondary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightRelaxed,
      ),
      bodySmall: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeXs,
        fontWeight: FontWeight.w400,
        color: AppColors.darkTextSecondary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightRelaxed,
      ),

      // Label Styles
      labelLarge: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeBase,
        fontWeight: FontWeight.w500,
        color: AppColors.darkPrimaryBlue,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightNormal,
      ),
      labelMedium: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeSm,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextSecondary,
        letterSpacing: ThemeConstants.letterSpacingNormal,
        height: ThemeConstants.lineHeightNormal,
      ),
      labelSmall: TextStyle(
        fontFamily: ThemeConstants.primaryFontFamily,
        fontSize: ThemeConstants.fontSizeXs,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextSecondary,
        letterSpacing: ThemeConstants.letterSpacingWide,
        height: ThemeConstants.lineHeightNormal,
      ),
    );
  }

  static TextStyle _getSnackBarContentStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeSm,
      fontWeight: FontWeight.w400,
      color: AppColors.darkTextPrimary,
      letterSpacing: ThemeConstants.letterSpacingNormal,
    );
  }

  static TextStyle _getDialogTitleStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeXl,
      fontWeight: FontWeight.w600,
      color: AppColors.darkTextPrimary,
      letterSpacing: ThemeConstants.letterSpacingTight,
    );
  }

  static TextStyle _getDialogContentStyle() {
    return TextStyle(
      fontFamily: ThemeConstants.primaryFontFamily,
      fontSize: ThemeConstants.fontSizeBase,
      fontWeight: FontWeight.w400,
      color: AppColors.darkTextSecondary,
      letterSpacing: ThemeConstants.letterSpacingNormal,
      height: ThemeConstants.lineHeightRelaxed,
    );
  }
}
