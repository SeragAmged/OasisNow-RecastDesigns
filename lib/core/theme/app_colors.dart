import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Palette ──────────────────────────────────────────────
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF242424);
  static const Color surfaceLight = Color(0xFF323232);
  static const Color primary = Color(0xFFE4B679);
  static const Color primaryLight = Color(0xFFFEE5C4);
  static const Color onPrimary = Color(0xFF000000);

  // UI Widget
  static const Color divider = Color(0xFFD9D9D9);
  static const Color socialButtonBorder = Color.fromRGBO(255, 255, 255, 0.21);
  static const Color fieldBorder = Color.fromRGBO(255, 255, 255, 0.18);
  static const Color fieldFill = Color(0xFF242424);
  static const Color buttonSecondary = Color(0xFF313131);
  static const Color ctaActiveBorder = Color.fromRGBO(255, 255, 255, 0.51);
  static const Color visibilityBg = Color.fromRGBO(186, 186, 186, 0.1);
  static const Color icon = Color(0xFFAAAAAA);
  static const Color error = Color(0xFFA91C1C);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color.fromRGBO(255, 255, 255, 0.6);
  static const Color textHint = Color(0xFFAAAAAA);
  static const Color textOnPrimary = Color(0xFF000000);
}
