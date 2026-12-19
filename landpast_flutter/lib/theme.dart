// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Restrained off-white palette for LandPast Telangana.
abstract final class LandPastColors {
  static const background = Color(0xFFF6F5F1);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFEFEDE7);
  static const border = Color(0xFFE2DFD7);
  static const borderStrong = Color(0xFFCBC6B9);

  static const primary = Color(0xFF264D47);
  static const primarySoft = Color(0xFFE6EFEC);
  static const primaryHover = Color(0xFF1D3B36);

  static const textPrimary = Color(0xFF1C242B);
  static const textSecondary = Color(0xFF5C6770);
  static const textTertiary = Color(0xFF838E96);

  static const riskLow = Color(0xFF2E7D5B);
  static const riskModerate = Color(0xFFB2741A);
  static const riskHigh = Color(0xFFB85020);
  static const riskCritical = Color(0xFF9E3434);

  static const noticeBg = Color(0xFFF7F2E8);
  static const noticeBorder = Color(0xFFE4D6BC);
  static const noticeText = Color(0xFF755522);

  static Color scoreColor(int score) {
    if (score < 25) return riskLow;
    if (score < 50) return riskModerate;
    if (score < 75) return riskHigh;
    return riskCritical;
  }

  static Color magnitudeColor(double magnitude) {
    if (magnitude >= 5.0) return riskCritical;
    if (magnitude >= 4.0) return riskHigh;
    if (magnitude >= 3.0) return riskModerate;
    return textSecondary;
  }
}

ThemeData buildLandPastTheme() {
  final baseText = GoogleFonts.interTextTheme();
  final colorScheme = const ColorScheme.light(
    primary: LandPastColors.primary,
    onPrimary: Colors.white,
    secondary: LandPastColors.primary,
    onSecondary: Colors.white,
    surface: LandPastColors.surface,
    onSurface: LandPastColors.textPrimary,
    error: LandPastColors.riskCritical,
    onError: Colors.white,
    outline: LandPastColors.border,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: LandPastColors.background,
    textTheme: baseText.apply(
      bodyColor: LandPastColors.textPrimary,
      displayColor: LandPastColors.textPrimary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: LandPastColors.surface,
      foregroundColor: LandPastColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: GoogleFonts.inter(
        color: LandPastColors.textPrimary,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
      ),
      shape: const Border(bottom: BorderSide(color: LandPastColors.border)),
    ),
    cardTheme: CardThemeData(
      color: LandPastColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: LandPastColors.border),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: LandPastColors.border,
      thickness: 1,
      space: 1,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: LandPastColors.primary,
        foregroundColor: Colors.white,
        disabledBackgroundColor: LandPastColors.surfaceMuted,
        disabledForegroundColor: LandPastColors.textTertiary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: LandPastColors.textPrimary,
        side: const BorderSide(color: LandPastColors.borderStrong),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: LandPastColors.primary,
        textStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: LandPastColors.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: LandPastColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: LandPastColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: LandPastColors.primary, width: 1.4),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: LandPastColors.textPrimary,
      contentTextStyle: GoogleFonts.inter(color: Colors.white, fontSize: 13),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
