import 'package:flutter/material.dart';

/// Project typography tokens. Keep in sync with [TypographyScreen].
class AppTypography {
  AppTypography._();

  static const displayLarge = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 57,
    height: 64 / 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const displayMedium = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 45,
    height: 52 / 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const displaySmall = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 36,
    height: 44 / 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const headlineLarge = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const headlineMedium = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 28,
    height: 36 / 28,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const headlineSmall = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const titleLarge = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  static const titleMedium = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.15,
  );

  static const titleSmall = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.1,
  );

  static const bodyLarge = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
  );

  static const bodyMedium = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
  );

  static const bodySmall = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
  );

  static const labelLarge = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  static const labelMedium = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  static const labelSmall = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 11,
    height: 16 / 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  static const catalog = <AppTypographyToken>[
    AppTypographyToken('Flutter/DisplayLarge', displayLarge),
    AppTypographyToken('Flutter/DisplayMedium', displayMedium),
    AppTypographyToken('Flutter/DisplaySmall', displaySmall),
    AppTypographyToken('Flutter/HeadlineLarge', headlineLarge),
    AppTypographyToken('Flutter/HeadlineMedium', headlineMedium),
    AppTypographyToken('Flutter/HeadlineSmall', headlineSmall),
    AppTypographyToken(
      'Flutter/TitleLarge',
      titleLarge,
      note: 'Bold title: modified from default Material TitleLarge.',
    ),
    AppTypographyToken(
      'Flutter/TitleMedium',
      titleMedium,
      note: 'Bold title: modified from default Material TitleMedium.',
    ),
    AppTypographyToken(
      'Flutter/TitleSmall',
      titleSmall,
      note: 'Bold title: modified from default Material TitleSmall.',
    ),
    AppTypographyToken('Flutter/BodyLarge', bodyLarge),
    AppTypographyToken('Flutter/BodyMedium', bodyMedium),
    AppTypographyToken('Flutter/BodySmall', bodySmall),
    AppTypographyToken('Flutter/LabelLarge', labelLarge),
    AppTypographyToken('Flutter/LabelMedium', labelMedium),
    AppTypographyToken('Flutter/LabelSmall', labelSmall),
  ];
}

class AppTypographyToken {
  const AppTypographyToken(this.name, this.style, {this.note});

  final String name;
  final TextStyle style;
  final String? note;

  String get description =>
      'Roboto · ${style.fontSize!.toStringAsFixed(0)}px / '
      '${(style.height! * style.fontSize!).toStringAsFixed(0)}px · '
      'w${_fontWeightValue(style.fontWeight)} · '
      'tracking ${style.letterSpacing ?? 0}';
}

int _fontWeightValue(FontWeight? weight) {
  return switch (weight) {
    FontWeight.w100 => 100,
    FontWeight.w200 => 200,
    FontWeight.w300 => 300,
    FontWeight.w400 => 400,
    FontWeight.w500 => 500,
    FontWeight.w600 => 600,
    FontWeight.w700 => 700,
    FontWeight.w800 => 800,
    FontWeight.w900 => 900,
    _ => 400,
  };
}
