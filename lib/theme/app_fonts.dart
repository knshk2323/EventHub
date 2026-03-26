import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Font helpers to ensure Kazakh characters are always rendered.
///
/// Issue: some fonts used in this app (DM Sans / Space Grotesk) may not include
/// Kazakh-specific Cyrillic glyphs, so those letters appear as missing glyphs.
class AppFonts {
  static bool _isKz(String lang) => lang == 'kz';

  static const List<String> _fallbackFamilies = [
    // Covers Kazakh Cyrillic reliably across platforms.
    'Noto Sans',
    // Android default (usually includes Kazakh Cyrillic).
    'Roboto',
    // Windows defaults.
    'Segoe UI',
    'Arial',
  ];

  static TextStyle dmSans({
    required String lang,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    final family = _isKz(lang) ? GoogleFonts.notoSans : GoogleFonts.dmSans;
    return family(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    ).copyWith(fontFamilyFallback: _fallbackFamilies);
  }

  static TextStyle spaceGrotesk({
    required String lang,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    final family = _isKz(lang) ? GoogleFonts.notoSans : GoogleFonts.spaceGrotesk;
    return family(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    ).copyWith(fontFamilyFallback: _fallbackFamilies);
  }
}

