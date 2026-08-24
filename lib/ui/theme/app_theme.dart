import 'package:flutter/material.dart';

class AppTheme {
  // Colors — Indigo Modern Palette
  static const Color primary      = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark  = Color(0xFF3730A3);
  static const Color primaryContainer = Color(0xFFEEF2FF);
  static const Color secondary    = Color(0xFFF59E0B);
  static const Color secondaryLight = Color(0xFFFFFBEB);

  static const Color surface      = Color(0xFFF8FAFC);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color onSurface    = Color(0xFF0F172A);
  static const Color onSurfaceMuted = Color(0xFF64748B);
  static const Color divider      = Color(0xFFE2E8F0);
  static const Color scaffoldBg   = Color(0xFFF1F5F9);

  static const Color success      = Color(0xFF10B981);
  static const Color warning      = Color(0xFFF59E0B);
  static const Color error        = Color(0xFFEF4444);
  static const Color inverse      = Color(0xFFFFFFFF);

  // Radii
  static const double radiusSm   = 8.0;
  static const double radiusMd   = 12.0;
  static const double radiusLg   = 16.0;
  static const double radiusXl   = 24.0;
  static const double radiusFull = 999.0;

  // Spacing (4px base)
  static const double space1  = 4.0;
  static const double space2  = 8.0;
  static const double space3  = 12.0;
  static const double space4  = 16.0;
  static const double space5  = 20.0;
  static const double space6  = 24.0;
  static const double space8  = 32.0;
  static const double space10 = 40.0;

  // Shadows
  static final List<BoxShadow> shadow1 = [
    BoxShadow(color: const Color(0x14000000), blurRadius: 4, offset: const Offset(0, 2)),
  ];
  static final List<BoxShadow> shadow2 = [
    BoxShadow(color: const Color(0x14000000), blurRadius: 8, offset: const Offset(0, 4)),
  ];
  static final List<BoxShadow> shadow3 = [
    BoxShadow(color: const Color(0x1F000000), blurRadius: 16, offset: const Offset(0, 8)),
  ];

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFF3730A3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  static const LinearGradient bodyGradient = LinearGradient(
    colors: [Color(0xFFEEF2FF), Color(0xFFF8FAFC)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static const LinearGradient saleGradient = LinearGradient(
    colors: [Color(0xFFFF4D4D), Color(0xFFFF6B6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient badgeGradient = LinearGradient(
    colors: [Color(0xFFFF3B30), Color(0xFFFF6961)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
