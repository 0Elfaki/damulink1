import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFFAF101A);
  static const Color primaryDark = Color(0xFF8C0F19);

  // Backgrounds
  static const Color background = Color(0xFFF4F6F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color mapPlaceholder = Color(0xFFE9EEEC);

  // Text
  static const Color textPrimary = Color(0xFF1A1D1E);
  static const Color textSecondary = Color(0xFF5B6366);

  // Borders
  static const Color border = Color(0xFFE2E6E4);

  // Semantic
  static const Color critical = Color(0xFFC0152F);
  static const Color warning = Color(0xFFE0902C);
  static const Color success = Color(0xFF2E9E5B);

  // Semantic text
  static const Color successText = Color(0xFF1E7A46);
  static const Color warningText = Color(0xFFA8631A);

  // Surface tints
  static const Color lightPink = Color(0xFFF6DDE1);
  static const Color lightGreen = Color(0xFFE3F5EA);
  static const Color lightAmber = Color(0xFFFBEBD7);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment(0.2, 0.0),
    end: Alignment(1.0, 1.0),
    colors: [Color(0xFFAF101A), Color(0xFF6B0C12)],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment(-0.5, -0.8),
    end: Alignment(1.0, 1.0),
    colors: [Color(0xFFC21A26), Color(0xFF8C0F19)],
  );

  // Legacy compatibility
  static const Color secondary = Color(0xFF1D3557);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color gray = Color(0xFF8D99AE);
  static const Color lightGray = Color(0xFFF1F1F1);
  static const Color darkGray = Color(0xFF6C757D);
  static const Color text = Color(0xFF2D3436);
  static const Color shadow = Color(0x1A000000);
  static const Color alertBg = Color(0xFFFFF3E0);
  static const Color alertBorder = Color(0xFFFF6B35);
  static const Color rewardsBg = Color(0xFFFFF5F5);
  static const Color accent = Color(0xFF0D6EFD);
}
