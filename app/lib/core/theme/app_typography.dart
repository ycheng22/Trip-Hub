import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static const List<String> fontFamilyFallback = [
    'Noto Sans SC',
    'PingFang SC',
    'Microsoft YaHei'
  ];

  static TextTheme get textTheme {
    return TextTheme(
      displaySmall: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 28,
          height: 34 / 28,
          fontWeight: FontWeight.w600,
        ),
      ),
      headlineSmall: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 22,
          height: 28 / 22,
          fontWeight: FontWeight.w600,
        ),
      ),
      titleLarge: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 18,
          height: 24 / 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      titleMedium: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 16,
          height: 22 / 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      bodyLarge: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 15,
          height: 22 / 15,
          fontWeight: FontWeight.w400,
        ),
      ),
      bodyMedium: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 14,
          height: 21 / 14,
          fontWeight: FontWeight.w400,
        ),
      ),
      bodySmall: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 13,
          height: 18 / 13,
          fontWeight: FontWeight.w400,
        ),
      ),
      labelSmall: GoogleFonts.inter(
        textStyle: const TextStyle(
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 12,
          height: 16 / 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
