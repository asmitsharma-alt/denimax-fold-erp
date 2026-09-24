import 'package:flutter/material.dart';

/// Apple Human Interface Guidelines (HIG) Semantic System Color Tokens
/// Calibrated for OLED Dark Mode with vibrancy, high contrast, and zero AI-slop.
class AppColors {
  // Apple HIG System Vibrancy Tints
  static const Color primary = Color(0xFF0A84FF); // iOS SystemBlue (Dark Vibrancy)
  static const Color primaryLight = Color(0xFF409CFF);
  static const Color primaryDark = Color(0xFF0062CC);
  static const Color secondary = Color(0xFF5E5CE6); // iOS SystemIndigo (Manufacturing & Tech)
  static const Color accent = Color(0xFF64D2FF); // iOS SystemTeal / Cyan (Washing treatments)

  // Pure iOS System Dark Backgrounds & Inset Grouped Surfaces
  static const Color background = Color(0xFF000000); // SystemBackground (Pure OLED Black)
  static const Color surface = Color(0xFF1C1C1E); // SecondarySystemBackground (Inset Grouped Cards)
  static const Color surfaceLight = Color(0xFF2C2C2E); // TertiarySystemBackground (Inputs, Chips)
  static const Color surfaceHighlight = Color(0xFF3A3A3C); // QuaternarySystemBackground (Active items)

  // Hairline Translucent Separators (Precision Machined Glass)
  static const Color border = Color(0x1FFFFFFF); // 12% Translucent White Hairline
  static const Color divider = Color(0x14FFFFFF); // 8% Translucent White Separator

  // Apple SF Semantic Text Hierarchy
  static const Color textPrimary = Color(0xFFFFFFFF); // Label (100% White)
  static const Color textSecondary = Color(0x99EBEBF5); // SecondaryLabel (60% White)
  static const Color textMuted = Color(0x4DEBEBF5); // TertiaryLabel (30% White)

  // Apple HIG Semantic Status & Feedback
  static const Color success = Color(0xFF30D158); // iOS SystemGreen (Balanced / Dispatched / Paid)
  static const Color warning = Color(0xFFFF9F0A); // iOS SystemOrange (Unallocated / Pending)
  static const Color error = Color(0xFFFF453A); // iOS SystemRed (Over-limit / Overdue)
  static const Color info = Color(0xFF64D2FF); // iOS SystemTeal (Status Info)

  // Factory Floor High-Contrast Palette
  static const Color floorDark = Color(0xFF000000);
  static const Color floorCard = Color(0xFF1C1C1E);
  static const Color floorAccent = Color(0xFF0A84FF);

  // Three Pillars Colors (Apple Semantic Tints)
  static const Color pillarStaff = Color(0xFFBF5AF2); // iOS SystemPurple
  static const Color pillarMaterials = Color(0xFF64D2FF); // iOS SystemTeal
  static const Color pillarOverhead = Color(0xFFFF9F0A); // iOS SystemOrange
}
