import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const fontFamily = 'Cairo';

  // Brand colors from the Qarya design.
  static const terracotta = Color(0xFFB85843);
  static const gold = Color(0xFFC98E3B);

  // Shared layout values for screens and components.
  static const radius = 12.0;
  static const spaceXs = 4.0;
  static const spaceSm = 8.0;
  static const spaceMd = 16.0;
  static const spaceLg = 24.0;
  static const spaceXl = 32.0;

  static const _lightBackground = Color(0xFFF9F6F0);
  static const _lightField = Color(0xFFFAF7F2);
  static const _lightInk = Color(0xFF2B2421);
  static const _lightMuted = Color(0xFF6B6059);
  static const _lightBorder = Color(0xFFE5DFD5);

  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? const Color(0xFF211A17) : _lightBackground;
    final field = isDark ? const Color(0xFF2D2420) : _lightField;
    final border = isDark ? const Color(0xFF51413A) : _lightBorder;

    final colors = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? const Color(0xFFFFB4A1) : terracotta,
      onPrimary: isDark ? const Color(0xFF4A160B) : Colors.white,
      // A darker gold for readable text on cream. Use AppTheme.gold for accents.
      secondary: isDark ? const Color(0xFFF4C278) : const Color(0xFF805515),
      onSecondary: isDark ? const Color(0xFF3B2500) : Colors.white,
      surface: background,
      surfaceContainerLow: field,
      onSurface: isDark ? const Color(0xFFF4E8DF) : _lightInk,
      onSurfaceVariant: isDark ? const Color(0xFFCFC1B8) : _lightMuted,
      outlineVariant: border,
    );

    const shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: background,
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );

    final text = base.textTheme.copyWith(
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: 14),
      bodySmall: base.textTheme.bodySmall?.copyWith(
        fontSize: 12,
        color: colors.onSurfaceVariant,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: base.textTheme.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );

    OutlineInputBorder inputBorder(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(radius)),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    final filledStyle = FilledButton.styleFrom(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      minimumSize: const Size(64, 44),
      padding: const EdgeInsets.symmetric(horizontal: spaceMd, vertical: 10),
      textStyle: text.labelLarge,
      shape: shape,
    );

    return base.copyWith(
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: text.titleLarge?.copyWith(color: colors.onSurface),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: field,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: spaceMd,
          vertical: 12,
        ),
        labelStyle: text.labelMedium?.copyWith(color: colors.onSurfaceVariant),
        floatingLabelStyle: text.labelMedium?.copyWith(color: colors.primary),
        hintStyle: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        prefixIconColor: colors.onSurfaceVariant,
        suffixIconColor: colors.onSurfaceVariant,
        border: inputBorder(border),
        enabledBorder: inputBorder(border),
        focusedBorder: inputBorder(colors.primary, 1.5),
        errorBorder: inputBorder(colors.error),
        focusedErrorBorder: inputBorder(colors.error, 1.5),
      ),
      filledButtonTheme: FilledButtonThemeData(style: filledStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: filledStyle.copyWith(elevation: const WidgetStatePropertyAll(0.0)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.primary),
          minimumSize: const Size(64, 44),
          textStyle: text.labelLarge,
          shape: shape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: text.labelMedium,
          shape: shape,
        ),
      ),
      cardTheme: CardThemeData(
        color: field,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: shape.copyWith(side: BorderSide(color: border)),
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.primary,
        selectionColor: colors.primary.withValues(alpha: 0.22),
        selectionHandleColor: colors.primary,
      ),
    );
  }
}
