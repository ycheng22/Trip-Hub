import 'package:flutter/material.dart';

/// IBM Plex Sans, bundled with the app. Main text 16 px, small text 14-15 px.
class AppTypography {
  static const String fontFamily = 'IBM Plex Sans';
  static const List<String> fontFamilyFallback = ['Noto Sans SC', 'PingFang SC', 'Microsoft YaHei'];

  static TextStyle _style(double size, double line, FontWeight weight, [double letterSpacing = 0]) => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
        fontSize: size,
        height: line / size,
        fontWeight: weight,
        letterSpacing: letterSpacing,
      );

  static final TextTheme textTheme = TextTheme(
    displayLarge: _style(48, 56, FontWeight.w700, -1),
    displayMedium: _style(40, 48, FontWeight.w700, -0.8),
    displaySmall: _style(36, 42, FontWeight.w700, -0.6),
    headlineLarge: _style(34, 40, FontWeight.w700, -0.6),
    headlineMedium: _style(28, 34, FontWeight.w700, -0.4),
    headlineSmall: _style(22, 27, FontWeight.w700, -0.2),
    titleLarge: _style(20, 26, FontWeight.w700), // page and block titles
    titleMedium: _style(17, 23, FontWeight.w700), // section titles
    titleSmall: _style(16, 22, FontWeight.w700), // item titles
    bodyLarge: _style(16, 22, FontWeight.w400),
    bodyMedium: _style(16, 22, FontWeight.w400),
    bodySmall: _style(15, 21, FontWeight.w400),
    labelLarge: _style(16, 22, FontWeight.w600), // buttons
    labelMedium: _style(14, 20, FontWeight.w600), // tags, small buttons
    labelSmall: _style(14, 20, FontWeight.w500), // captions
  );
}
