import 'package:flutter/material.dart';

/// The one radius scale used by every surface and control.
class AppRadius {
  static const double small = 8.0;
  static const double control = 12.0;
  static const double card = 16.0;
}

/// Colours by role. Read them with `context.colors`.
class AppColors extends ThemeExtension<AppColors> {
  final Color paper;
  final Color surface;
  final Color ink;
  final Color muted;
  final Color hairline;
  final Color fieldBorder;

  /// Orange. Only for the active or most important thing on a screen.
  final Color accent;

  /// Orange that stays readable as text on [paper] and [surface].
  final Color accentText;
  final Color success;
  final Color danger;

  /// The single dark block on the home screen.
  final Color panel;
  final Color panelMuted;
  final Color panelLine;

  /// Avatar tints, from the youngest stage to the oldest.
  final List<Color> avatarFill;
  final List<Color> avatarInk;

  const AppColors({
    required this.paper,
    required this.surface,
    required this.ink,
    required this.muted,
    required this.hairline,
    required this.fieldBorder,
    required this.accent,
    required this.accentText,
    required this.success,
    required this.danger,
    required this.panel,
    required this.panelMuted,
    required this.panelLine,
    required this.avatarFill,
    required this.avatarInk,
  });

  /// Text and icons on [accent], in both themes.
  static const Color onAccent = Color(0xFF16213A);
  static const Color onPanel = Colors.white;

  static const AppColors light = AppColors(
    paper: Color(0xFFF3F4F1),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF16213A),
    muted: Color(0xFF586275),
    hairline: Color(0xFFE0E2DD),
    fieldBorder: Color(0xFF8A92A0),
    accent: Color(0xFFF08A24),
    accentText: Color(0xFF9C4A05),
    success: Color(0xFF1B7045),
    danger: Color(0xFFB42318),
    panel: Color(0xFF16213A),
    panelMuted: Color(0xFFAEB8CE),
    panelLine: Color(0xFF33405F),
    avatarFill: [Color(0xFFE4E8F0), Color(0xFFBCC7DC), Color(0xFF32426A)],
    avatarInk: [Color(0xFF16213A), Color(0xFF16213A), Color(0xFFFFFFFF)],
  );

  static const AppColors dark = AppColors(
    paper: Color(0xFF0B101C),
    surface: Color(0xFF141B2C),
    ink: Color(0xFFECEEF4),
    muted: Color(0xFF9DA8BF),
    hairline: Color(0xFF263049),
    fieldBorder: Color(0xFF5D6A8E),
    accent: Color(0xFFF3933A),
    accentText: Color(0xFFF6A65B),
    success: Color(0xFF6FCF9B),
    danger: Color(0xFFFF9086),
    panel: Color(0xFF1D2844),
    panelMuted: Color(0xFFAEB8CE),
    panelLine: Color(0xFF38466A),
    avatarFill: [Color(0xFF253050), Color(0xFF43547F), Color(0xFFB4C1DF)],
    avatarInk: [Color(0xFFECEEF4), Color(0xFFECEEF4), Color(0xFF16213A)],
  );

  @override
  AppColors copyWith() => this;

  /// The two themes are finished on their own, so there is nothing to blend.
  @override
  AppColors lerp(AppColors? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

extension AppThemeContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  TextTheme get text => Theme.of(this).textTheme;
}
