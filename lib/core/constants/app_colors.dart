import 'package:flutter/material.dart';

/// Apple Human Interface Guidelines (HIG) Semantic System Color Tokens
/// Automatically adapts between iOS OLED Dark Mode and iOS Clean Light Mode.
class AppColors {
  /// Detects whether the current device is in Dark Mode.
  static bool get isDark {
    try {
      return WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark;
    } catch (_) {
      return true;
    }
  }

  // --- Dark Mode Palettes (OLED Inset Grouped) ---
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF1C1C1E);
  static const Color darkSurfaceGrouped = Color(0xFF1C1C1E);
  static const Color darkSurfaceLight = Color(0xFF2C2C2E);
  static const Color darkSurfaceHighlight = Color(0xFF3A3A3C);
  static const Color darkSurfaceElevated = Color(0xFF2C2C2E);
  static const Color darkBorder = Color(0x1FFFFFFF);
  static const Color darkDivider = Color(0x14FFFFFF);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0x99EBEBF5);
  static const Color darkTextMuted = Color(0x4DEBEBF5);
  static const Color darkPrimary = Color(0xFF0A84FF);
  static const Color darkPrimaryLight = Color(0xFF409CFF);
  static const Color darkPrimaryDark = Color(0xFF0062CC);
  static const Color darkSecondary = Color(0xFF5E5CE6);
  static const Color darkAccent = Color(0xFF64D2FF);
  static const Color darkSuccess = Color(0xFF30D158);
  static const Color darkWarning = Color(0xFFFF9F0A);
  static const Color darkError = Color(0xFFFF453A);
  static const Color darkInfo = Color(0xFF64D2FF);

  // --- Light Mode Palettes (Apple Inset Grouped Light) ---
  static const Color lightBackground = Color(0xFFF2F2F7); // iOS SystemGroupedBackground
  static const Color lightSurface = Color(0xFFFFFFFF); // iOS Inset Grouped Card
  static const Color lightSurfaceGrouped = Color(0xFFFFFFFF);
  static const Color lightSurfaceLight = Color(0xFFE5E5EA); // iOS SystemGray6 / Inputs
  static const Color lightSurfaceHighlight = Color(0xFFD1D1D6);
  static const Color lightSurfaceElevated = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0x1F000000); // 12% Translucent Black Hairline
  static const Color lightDivider = Color(0x14000000); // 8% Translucent Black Separator
  static const Color lightTextPrimary = Color(0xFF000000); // iOS Label
  static const Color lightTextSecondary = Color(0x993C3C43); // iOS SecondaryLabel (60%)
  static const Color lightTextMuted = Color(0x4D3C3C43); // iOS TertiaryLabel (30%)
  static const Color lightPrimary = Color(0xFF007AFF); // iOS SystemBlue (Light)
  static const Color lightPrimaryLight = Color(0xFF3498FF);
  static const Color lightPrimaryDark = Color(0xFF0051A8);
  static const Color lightSecondary = Color(0xFF5856D6); // iOS SystemIndigo (Light)
  static const Color lightAccent = Color(0xFF0071A4); // iOS Deep Teal
  static const Color lightSuccess = Color(0xFF34C759); // iOS SystemGreen (Light)
  static const Color lightWarning = Color(0xFFFF9500); // iOS SystemOrange (Light)
  static const Color lightError = Color(0xFFFF3B30); // iOS SystemRed (Light)
  static const Color lightInfo = Color(0xFF0071A4);

  // --- Active Dynamic Getters (Auto-switching with Android OS) ---
  static Color get primary => isDark ? darkPrimary : lightPrimary;
  static Color get primaryLight => isDark ? darkPrimaryLight : lightPrimaryLight;
  static Color get primaryDark => isDark ? darkPrimaryDark : lightPrimaryDark;
  static Color get secondary => isDark ? darkSecondary : lightSecondary;
  static Color get accent => isDark ? darkAccent : lightAccent;

  static Color get background => isDark ? darkBackground : lightBackground;
  static Color get surface => isDark ? darkSurface : lightSurface;
  static Color get surfaceGrouped => isDark ? darkSurfaceGrouped : lightSurfaceGrouped;
  static Color get surfaceLight => isDark ? darkSurfaceLight : lightSurfaceLight;
  static Color get surfaceHighlight => isDark ? darkSurfaceHighlight : lightSurfaceHighlight;
  static Color get surfaceElevated => isDark ? darkSurfaceElevated : lightSurfaceElevated;

  static Color get border => isDark ? darkBorder : lightBorder;
  static Color get divider => isDark ? darkDivider : lightDivider;

  static Color get textPrimary => isDark ? darkTextPrimary : lightTextPrimary;
  static Color get textSecondary => isDark ? darkTextSecondary : lightTextSecondary;
  static Color get textMuted => isDark ? darkTextMuted : lightTextMuted;

  static Color get success => isDark ? darkSuccess : lightSuccess;
  static Color get warning => isDark ? darkWarning : lightWarning;
  static Color get error => isDark ? darkError : lightError;
  static Color get info => isDark ? darkInfo : lightInfo;

  static Color get floorDark => isDark ? darkBackground : lightBackground;
  static Color get floorCard => isDark ? darkSurface : lightSurface;
  static Color get floorAccent => isDark ? darkPrimary : lightPrimary;

  static Color get pillarStaff => isDark ? const Color(0xFFBF5AF2) : const Color(0xFFAF52DE);
  static Color get pillarMaterials => isDark ? const Color(0xFF64D2FF) : const Color(0xFF0071A4);
  static Color get pillarOverhead => isDark ? const Color(0xFFFF9F0A) : const Color(0xFFFF9500);
}
