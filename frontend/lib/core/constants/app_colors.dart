import 'package:flutter/material.dart';

class AppColors {
  // Main Theme Colors (Yellow/Orange Vibe)
  static const Color primaryColor = Color(0xFFFFB300); // Deep Yellow / Gold
  static const Color primaryDark = Color(
    0xFFF57C00,
  ); // Orange for accents/gradients
  static const Color primaryLight = Color(
    0xFFFFE082,
  ); // Light yellow for backgrounds

  // Background & Surface
  static const Color backgroundColor = Color(0xFFFFFFFF); // Pure White
  static const Color scaffoldBackground = Color(
    0xFFF9FAFB,
  ); // Very light grey for some screens

  // Text Colors
  static const Color textHeader = Color(
    0xFF111827,
  ); // Almost Black for Headings
  static const Color textBody = Color(
    0xFF6B7280,
  ); // Grey for descriptions/subtitles

  // Utility/Status Colors
  static const Color success = Color(0xFF22C55E); // Green checkmark in your UI
  static const Color error = Color(0xFFEF4444);

  // Custom Card Colors (From your grid UI)
  static const Color cardBlue = Color(0xFF3B82F6);
  static const Color cardGreen = Color(0xFF10B981);
  static const Color cardPurple = Color(0xFF8B5CF6);
}
