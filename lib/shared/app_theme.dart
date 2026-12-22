import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mr_mm/shared/app_colors.dart';

typedef FontBuilder = TextStyle Function({
  double? fontSize,
  FontWeight? fontWeight,
  double? height,
  double? letterSpacing,
  Color? color,
});

class AppTheme {
  static final ThemeData lightTheme = build(AppColors.light, Brightness.light);
  static final ThemeData darkTheme = build(AppColors.dark, Brightness.dark);

  /// [font] can be replaced in tests, where fonts can't be downloaded.
  static ThemeData build(
    AppColors c,
    Brightness brightness, {
    FontBuilder font = GoogleFonts.bricolageGrotesque,
  }) {
    final text = _textTheme(c, font);
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.light.ink,
      brightness: brightness,
    ).copyWith(
      primary: c.ink,
      onPrimary: c.surface,
      secondary: c.accent,
      onSecondary: AppColors.onAccent,
      surface: c.surface,
      onSurface: c.ink,
      onSurfaceVariant: c.muted,
      surfaceTint: Colors.transparent,
      outline: c.fieldBorder,
      outlineVariant: c.hairline,
      error: c.danger,
      onError: c.surface,
    );
    final controlShape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.control));

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      primaryColor: c.panel,
      scaffoldBackgroundColor: c.paper,
      canvasColor: c.surface,
      textTheme: text,
      extensions: [c],
      dividerTheme: DividerThemeData(color: c.hairline, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: c.ink, size: 24),
      appBarTheme: AppBarTheme(
        backgroundColor: c.paper,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: 64,
        titleSpacing: 4,
        titleTextStyle: text.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.ink,
          foregroundColor: c.surface,
          disabledBackgroundColor: c.ink,
          disabledForegroundColor: c.surface,
          minimumSize: const Size(64, 52),
          textStyle: text.labelLarge,
          shape: controlShape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.accentText,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          textStyle: text.labelLarge,
          shape: controlShape,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.accent,
        foregroundColor: AppColors.onAccent,
        elevation: 2,
        highlightElevation: 2,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.card)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: c.ink),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected)
                ? AppColors.onAccent
                : c.muted),
        trackColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected) ? c.accent : c.paper),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) =>
            states.contains(WidgetState.selected) ? c.accent : c.fieldBorder),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.panel,
        contentTextStyle: text.bodyMedium!.copyWith(color: AppColors.onPanel),
        behavior: SnackBarBehavior.floating,
        shape: controlShape,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.accent,
        selectionColor: c.accent.withAlpha(70),
        selectionHandleColor: c.accent,
      ),
      inputDecorationTheme: _inputTheme(c, text),
    );
  }

  static InputDecorationTheme _inputTheme(AppColors c, TextTheme text) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderSide: BorderSide(color: color, width: width),
          borderRadius: BorderRadius.circular(AppRadius.control),
        );
    return InputDecorationTheme(
      filled: true,
      fillColor: c.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      hintStyle: text.bodyLarge!.copyWith(color: c.muted),
      errorStyle: text.bodySmall!.copyWith(color: c.danger),
      errorMaxLines: 4,
      suffixIconColor: c.muted,
      prefixIconColor: c.muted,
      border: border(c.fieldBorder),
      enabledBorder: border(c.fieldBorder),
      focusedBorder: border(c.accent, 2),
      errorBorder: border(c.danger),
      focusedErrorBorder: border(c.danger, 2),
    );
  }

  static TextTheme _textTheme(AppColors c, FontBuilder font) {
    TextStyle style(double size, FontWeight weight, double height,
            {double spacing = 0, Color? color}) =>
        font(
          fontSize: size,
          fontWeight: weight,
          height: height,
          letterSpacing: spacing,
          color: color ?? c.ink,
        );
    const medium = FontWeight.w500;
    const semi = FontWeight.w600;
    return TextTheme(
      displaySmall: style(38, semi, 1.05, spacing: -1),
      headlineMedium: style(30, semi, 1.15, spacing: -0.6),
      headlineSmall: style(24, semi, 1.2, spacing: -0.4),
      titleLarge: style(21, semi, 1.25, spacing: -0.2),
      titleMedium: style(17, semi, 1.3),
      titleSmall: style(15, semi, 1.35),
      bodyLarge: style(16, FontWeight.w400, 1.45),
      bodyMedium: style(15, FontWeight.w400, 1.45, color: c.muted),
      bodySmall: style(13, FontWeight.w400, 1.4, color: c.muted),
      labelLarge: style(16, semi, 1.25),
      labelMedium: style(14, medium, 1.3),
      labelSmall: style(13, medium, 1.3, color: c.muted),
    );
  }
}

extension TabularFigures on TextStyle {
  /// Figures of equal width, for times, dates and grades.
  TextStyle get tabular =>
      copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}
