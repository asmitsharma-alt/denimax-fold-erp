import 'package:flutter/material.dart';

class AppColors {
  // Denim & Indigo Palette
  static const Color primary = Color(0xFF1E3A8A); // Deep Denim Blue
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF172554);
  static const Color accent = Color(0xFF0284C7); // Indigo wash accent
  static const Color secondary = Color(0xFF0D9488); // Cyan-teal for finished lots

  // Surface & Neutrals
  static const Color background = Color(0xFF0F172A); // Rich dark slate
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);
  static const Color surfaceHighlight = Color(0xFF475569);
  static const Color border = Color(0xFF334155);
  static const Color divider = Color(0xFF1E293B);

  // High Contrast Text
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  // Status & Alerts
  static const Color success = Color(0xFF10B981); // Emerald green (Balanced / Dispatched)
  static const Color warning = Color(0xFFF59E0B); // Amber (Unallocated pieces)
  static const Color error = Color(0xFFEF4444); // Crimson (Allocation over-limit / negative)
  static const Color info = Color(0xFF38BDF8); // Sky blue

  // Factory Floor High-Contrast Palette
  static const Color floorDark = Color(0xFF050811);
  static const Color floorCard = Color(0xFF111827);
  static const Color floorAccent = Color(0xFF60A5FA);

  // Three Pillars Colors
  static const Color pillarStaff = Color(0xFF8B5CF6); // Purple
  static const Color pillarMaterials = Color(0xFF06B6D4); // Cyan
  static const Color pillarOverhead = Color(0xFFF97316); // Orange
}
