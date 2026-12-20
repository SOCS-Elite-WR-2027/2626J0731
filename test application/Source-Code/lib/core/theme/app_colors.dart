import 'package:flutter/material.dart';

/// Semantic color tokens for Legal Awareness (Material 3 light and dark).
abstract final class AppColors {
  // Primary — Civic Deep Slate Navy
  static const Color primaryLight = Color(0xFF1B3A57);
  static const Color primaryDark = Color(0xFF9CC5F0);

  // Secondary / Safety Accent — Warm Amber
  static const Color secondaryLight = Color(0xFFC9821E);
  static const Color secondaryDark = Color(0xFFF2B866);

  // Success / Completed — Emerald
  static const Color successLight = Color(0xFF2E7D5B);
  static const Color successDark = Color(0xFF7AD0A6);

  // Urgent Warning — Crimson
  static const Color errorLight = Color(0xFFB3261E);
  static const Color errorDark = Color(0xFFF2B8B5);

  // Surfaces
  static const Color canvasLight = Color(0xFFF6F8FA);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color canvasDark = Color(0xFF0F1720);
  static const Color cardDark = Color(0xFF18222F);

  // Subtle semantic containers
  static const Color warningBgLight = Color(0xFFFFF4E0);
  static const Color warningBgDark = Color(0xFF332612);
  static const Color successBgLight = Color(0xFFE6F4EE);
  static const Color successBgDark = Color(0xFF142D23);
  static const Color errorBgLight = Color(0xFFFCE8E6);
  static const Color errorBgDark = Color(0xFF351918);
}
