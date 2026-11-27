import 'package:flutter/material.dart';

import '../../domain/models/app_settings.dart';

/// OCP: Centralized palette, radius and text-scale configurations.
class AppTheme {
  AppTheme._();

  static const Map<ThemePalette, Color> colors = {
    ThemePalette.violet: Color(0xFF7657E8),
    ThemePalette.rose: Color(0xFFE65386),
    ThemePalette.coral: Color(0xFFF07869),
    ThemePalette.orange: Color(0xFFEA963F),
    ThemePalette.turquoise: Color(0xFF20AFA5),
    ThemePalette.blue: Color(0xFF397DD8),
    ThemePalette.green: Color(0xFF41996A),
  };

  static double radius(UiStyle style) => switch (style) {
    UiStyle.rounded => 24,
    UiStyle.soft => 15,
    UiStyle.crisp => 7,
  };

  static double scale(TextScale scale) => switch (scale) {
    TextScale.small => 0.9,
    TextScale.normal => 1.0,
    TextScale.large => 1.12,
    TextScale.xLarge => 1.25,
  };

  static ThemeData light(AppSettings settings) {
    return _build(settings, Brightness.light);
  }

  static ThemeData dark(AppSettings settings) {
    return _build(settings, Brightness.dark);
  }

  static ThemeData _build(AppSettings settings, Brightness brightness) {
    final seed = colors[settings.palette]!;
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );

    final r = radius(settings.uiStyle);

    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
    );

    return baseTheme.copyWith(
      scaffoldBackgroundColor: brightness == Brightness.dark
          ? const Color(0xFF0c0b12)
          : const Color(0xFFf4f4f9),

      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(r),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(r)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? seed : null,
        ),
      ),
    );
  }
}
