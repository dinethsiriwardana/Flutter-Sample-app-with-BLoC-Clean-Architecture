import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

/// Extension to simplify responsive values throughout the app
extension ResponsiveValues on BuildContext {
  /// Returns a responsive double value with predefined breakpoints
  double responsive({required double mobile, double? tablet, double? desktop}) {
    return ResponsiveValue<double>(
      this,
      defaultValue: mobile,
      conditionalValues: [
        if (tablet != null) Condition.equals(name: TABLET, value: tablet),
        if (desktop != null) Condition.largerThan(name: TABLET, value: desktop),
      ],
    ).value;
  }

  /// Common responsive spacing values
  double get spacing4 => responsive(mobile: 4, tablet: 6, desktop: 8);
  double get spacing8 => responsive(mobile: 8, tablet: 12, desktop: 16);
  double get spacing12 => responsive(mobile: 12, tablet: 16, desktop: 20);
  double get spacing16 => responsive(mobile: 16, tablet: 20, desktop: 24);
  double get spacing20 => responsive(mobile: 20, tablet: 24, desktop: 28);
  double get spacing24 => responsive(mobile: 24, tablet: 28, desktop: 32);
  double get spacing32 => responsive(mobile: 32, tablet: 40, desktop: 48);
  double get spacing48 => responsive(mobile: 48, tablet: 56, desktop: 64);

  /// Common responsive font sizes
  double get fontSizeSmall => responsive(mobile: 14, tablet: 16, desktop: 18);
  double get fontSizeBase => responsive(mobile: 16, tablet: 18, desktop: 20);
  double get fontSizeLarge => responsive(mobile: 20, tablet: 24, desktop: 28);
  double get fontSizeTitle => responsive(mobile: 28, tablet: 32, desktop: 36);

  /// Common responsive icon sizes
  double get iconSizeSmall => responsive(mobile: 20, tablet: 24, desktop: 28);
  double get iconSizeBase => responsive(mobile: 24, tablet: 28, desktop: 32);
  double get iconSizeLarge => responsive(mobile: 28, tablet: 32, desktop: 36);

  /// Common responsive button heights
  double get buttonHeightSmall =>
      responsive(mobile: 40, tablet: 48, desktop: 56);
  double get buttonHeightBase =>
      responsive(mobile: 48, tablet: 56, desktop: 64);
  double get buttonHeightLarge =>
      responsive(mobile: 56, tablet: 64, desktop: 72);

  /// Common responsive container widths
  double get containerWidthSmall =>
      responsive(mobile: 350, tablet: 450, desktop: 400);
  double get containerWidthBase =>
      responsive(mobile: 450, tablet: 600, desktop: 500);
  double get containerWidthLarge =>
      responsive(mobile: 500, tablet: 700, desktop: 600);
}
