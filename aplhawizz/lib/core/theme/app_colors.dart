import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFFFF6B00); // Premium Vibrant Orange
  static const Color primaryLight = Color(0xFFFF9E66);
  static const Color primaryDark = Color(0xFFCC5500);

  // Background Colors
  static const Color background = Color(0xFFF9FAFB); // Very light grey
  static const Color surface = Colors.white;
  static const Color cardBg = Colors.white;

  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937); // Dark Slate
  static const Color textSecondary = Color(0xFF4B5563); // Medium Grey
  static const Color textMuted = Color(0xFF9CA3AF); // Light Grey

  // Gradients
  static const Gradient promoGradient = LinearGradient(
    colors: [
      Color(0xFFFCD34D), // Yellow
      Color(0xFFF59E0B), // Deep Amber/Yellow
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient orangeGradient = LinearGradient(
    colors: [
      Color(0xFFFF9E66),
      Color(0xFFFF6B00),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Status & Semantic Colors
  static const Color success = Color(0xFF10B981); // Emerald Green
  static const Color warning = Color(0xFFFBBF24); // Amber
  static const Color error = Color(0xFFEF4444); // Red
  static const Color info = Color(0xFF3B82F6); // Blue

  // Accents & Borders
  static const Color border = Color(0xFFE5E7EB); // Cool grey border
  static const Color shadow = Color(0x08000000); // Subtle shadow
  static const Color shadowMedium = Color(0x0F000000);
}
