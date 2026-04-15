import 'package:flutter/material.dart';

/// App Colors - Peach/Orange Theme from reference image
class AppColors {
  // Primary - Peach/Orange (from image)
  static const Color primary = Color(0xFFFF8C69); // Soft peach/coral
  static const Color primaryLight = Color(0xFFFFB4A2); // Lighter peach
  static const Color primaryDark = Color(0xFFE66A4D); // Darker coral

  // Secondary - Brown/Dark (for FAB and accents)
  static const Color secondary = Color(0xFF5D4037); // Dark brown
  static const Color secondaryLight = Color(0xFF8D6E63); // Light brown
  static const Color secondaryDark = Color(0xFF3E2723); // Darker brown

  // Accent Colors (for routine icons)
  static const Color accentOrange = Color(0xFFFF8C69); // Water glass
  static const Color accentGreen = Color(0xFF81C784); // Meditate
  static const Color accentPurple = Color(0xFFCE93D8); // Stretch
  static const Color accentPink = Color(0xFFF48FB1); // Walk
  static const Color accentBell = Color(0xFFFF7043); // Orange bell

  // Background - Light pink/beige gradient colors
  static const Color background = Color(0xFFFDF6F3); // Very light peach
  static const Color backgroundGradientStart = Color(0xFFFDF6F3); // Light peach
  static const Color backgroundGradientEnd = Color(0xFFF5E6E0); // Dusty peach

  // Surface - White with slight warmth
  static const Color surface = Colors.white;
  static const Color surfaceVariant = Color(0xFFF5F5F5);

  // Error - Soft red
  static const Color error = Color(0xFFE57373);
  static const Color errorLight = Color(0xFFEF9A9A);

  // Success - Soft green matching accent
  static const Color success = Color(0xFF81C784);
  static const Color successLight = Color(0xFFA5D6A7);

  // Text - Dark for contrast on light background
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Colors.white;
  static const Color onBackground = Color(0xFF3D3D3D); // Dark gray
  static const Color onSurface = Color(0xFF3D3D3D);
  static const Color onError = Colors.white;

  // Status colors - softer variants
  static const Color online = Color(0xFF81C784);
  static const Color offline = Color(0xFFBDBDBD);
  static const Color warning = Color(0xFFFFB74D);
  static const Color info = Color(0xFF90CAF9);

  // Timeline/dot colors
  static const Color dotActive = Color(0xFFFF8C69);
  static const Color dotInactive = Color(0xFFE0E0E0);

  // Card colors for different statuses
  static const Color cardWater = Color(0xFFFFE0D6); // Light peach background
  static const Color cardMeditate = Color(0xFFE8F5E9); // Light green
  static const Color cardStretch = Color(0xFFF3E5F5); // Light purple
  static const Color cardWalk = Color(0xFFFCE4EC); // Light pink
}
