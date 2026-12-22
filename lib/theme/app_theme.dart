import 'package:flutter/material.dart';
import '../models/subject_model.dart';

class AppColors {
  AppColors._();

  // Dark Mode Palette
  static const Color darkBgTop = Color(0xFF070E2E);
  static const Color darkBgBottom = Color(0xFF040819);
  static const Color darkSurface = Color(0xFF10193C);
  static const Color darkNavBg = Color(0xFF08102E);

  // Light Mode Palette
  static const Color lightBgTop = Color(0xFFF8FAFC);
  static const Color lightBgBottom = Color(0xFFEEF2F9);
  static const Color lightSurface = Color(0xFFFFFFFF);

  // Brand Accents
  static const Color purple = Color(0xFF7C3AED);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color blue = Color(0xFF38BDF8);
  static const Color magenta = Color(0xFFF472B6);
}

class AccentStyle {
  const AccentStyle({
    required this.gradientColors,
    required this.borderColor,
    required this.iconColor,
  });

  final List<Color> gradientColors;
  final Color borderColor;
  final Color iconColor;
}

class AppTheme {
  AppTheme._();

  static AccentStyle accentStyle(SubjectAccent accent, bool isDark) {
    if (isDark) {
      switch (accent) {
        case SubjectAccent.blue:
          return const AccentStyle(
            gradientColors: [Color(0xB8104888), Color(0xE60C224E)],
            borderColor: Color(0x6B38BDF8),
            iconColor: Color(0xFF38BDF8),
          );
        case SubjectAccent.purple:
          return const AccentStyle(
            gradientColors: [Color(0xB8482A84), Color(0xEA1E164A)],
            borderColor: Color(0x75A78BFA),
            iconColor: Color(0xFFC4B5FD),
          );
        case SubjectAccent.teal:
          return const AccentStyle(
            gradientColors: [Color(0xBD0C5C72), Color(0xEA0A263E)],
            borderColor: Color(0x6B2DD4BF),
            iconColor: Color(0xFF67E8F9),
          );
        case SubjectAccent.magenta:
          return const AccentStyle(
            gradientColors: [Color(0xB87A2A5E), Color(0xEA38143E)],
            borderColor: Color(0x70F472B6),
            iconColor: Color(0xFFF9A8D4),
          );
      }
    }

    switch (accent) {
      case SubjectAccent.blue:
        return const AccentStyle(
          gradientColors: [Color(0xFFE0F2FE), Color(0xFFDBEAFE)],
          borderColor: Color(0xFF93C5FD),
          iconColor: Color(0xFF0284C7),
        );
      case SubjectAccent.purple:
        return const AccentStyle(
          gradientColors: [Color(0xFFEDE9FE), Color(0xFFF3E8FF)],
          borderColor: Color(0xFFC4B5FD),
          iconColor: Color(0xFF7C3AED),
        );
      case SubjectAccent.teal:
        return const AccentStyle(
          gradientColors: [Color(0xFFCCFBF1), Color(0xFFCFFAFE)],
          borderColor: Color(0xFF5EEAD4),
          iconColor: Color(0xFF0D9488),
        );
      case SubjectAccent.magenta:
        return const AccentStyle(
          gradientColors: [Color(0xFFFCE7F3), Color(0xFFFAE8FF)],
          borderColor: Color(0xFFF9A8D4),
          iconColor: Color(0xFFDB2777),
        );
    }
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.purple,
      brightness: Brightness.dark,
      primary: AppColors.purple,
      secondary: AppColors.cyan,
      surface: AppColors.darkSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkBgTop,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: Colors.white,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF4F46E5),
      brightness: Brightness.light,
      primary: const Color(0xFF4F46E5),
      secondary: const Color(0xFF0891B2),
      surface: AppColors.lightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightBgTop,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: Color(0xFF0F172A),
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}
