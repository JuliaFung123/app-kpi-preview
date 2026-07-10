import 'package:flutter/material.dart';

/// Material Design 3 theme for mobile and web.
///
/// Flutter ships Material 3 in the SDK (`package:flutter/material.dart`).
/// No extra design-system package is required for the default component set.
class AppTheme {
  AppTheme._();

  static const Color seedColor = Color(0xFF0047CC);

  static ThemeData light() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFF0047CC),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFF155DFC),
          onPrimaryContainer: const Color(0xFFECEEFF),
          secondary: const Color(0xFF5F5A7D),
          onSecondary: Colors.white,
          secondaryContainer: const Color(0xFFDDD6FF),
          onSecondaryContainer: const Color(0xFF605B7E),
          tertiary: const Color(0xFF6F5D00),
          onTertiary: Colors.white,
          tertiaryContainer: const Color(0xFFFFD900),
          onTertiaryContainer: const Color(0xFF715F00),
          error: const Color(0xFF940004),
          onError: Colors.white,
          errorContainer: const Color(0xFFC10007),
          onErrorContainer: const Color(0xFFFFCEC7),
          surface: const Color(0xFFFAF8FF),
          onSurface: const Color(0xFF191B24),
          onSurfaceVariant: const Color(0xFF434656),
          outline: const Color(0xFF737687),
          outlineVariant: const Color(0xFFC3C5D9),
          inversePrimary: const Color(0xFFB6C4FF),
          surfaceContainerLowest: Colors.white,
          surfaceContainerLow: const Color(0xFFF3F2FF),
          surfaceContainer: const Color(0xFFEDEDFA),
          surfaceContainerHigh: const Color(0xFFE7E7F4),
          surfaceContainerHighest: const Color(0xFFE1E1EE),
          surfaceBright: const Color(0xFFFAF8FF),
          surfaceDim: const Color(0xFFD9D9E6),
          shadow: Colors.black,
          scrim: Colors.black,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );

    return ThemeData(useMaterial3: true, colorScheme: colorScheme);
  }
}
