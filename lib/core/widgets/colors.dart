import 'package:flutter/material.dart';

/// One complete set of color tokens. The app ships a light and a dark one.
@immutable
class AppPalette {
  final Brightness brightness;

  /// Page background gradient (top-left → bottom-right).
  final Color background1;
  final Color background2;

  /// Titles, names, bullets.
  final Color textColor;

  /// Body text, icons, icon-box outlines.
  final Color textSecondary;

  /// Brand accent: tab indicator, badges, buttons, initials boxes, sidebar title.
  final Color accent;

  /// Text/icons drawn on top of [accent].
  final Color onAccent;

  /// Base color for card outlines and dividers (alpha applied per use).
  final Color outlineBase;

  /// Very light fill for cards and chips.
  final Color cardFill;

  /// Banner gradient + icon for image-less highlight cards.
  final Color cover1;
  final Color cover2;
  final Color coverIcon;

  final Color error;

  const AppPalette({
    required this.brightness,
    required this.background1,
    required this.background2,
    required this.textColor,
    required this.textSecondary,
    required this.accent,
    required this.onAccent,
    required this.outlineBase,
    required this.cardFill,
    required this.cover1,
    required this.cover2,
    required this.coverIcon,
    required this.error,
  });

  /// "Ivory & Clay": warm paper background, ink text, terracotta accent.
  static const light = AppPalette(
    brightness: Brightness.light,
    background1: Color(0xFFFBF8F3),
    background2: Color(0xFFF1E7DB),
    textColor: Color(0xFF2A2420),
    textSecondary: Color(0xFF5E544C),
    accent: Color(0xFFB0532C),
    onAccent: Color(0xFFFFFFFF),
    outlineBase: Color(0xFF6B5546),
    cardFill: Color(0x99FFFFFF),
    cover1: Color(0xFFF3DCCB),
    cover2: Color(0xFFE2AE8E),
    coverIcon: Color(0xFF8A3B1B),
    error: Color(0xFFB3261E),
  );

  /// "Charcoal & Ember": the same hues for night viewing.
  static const dark = AppPalette(
    brightness: Brightness.dark,
    background1: Color(0xFF1A1715),
    background2: Color(0xFF2C2420),
    textColor: Color(0xFFF1E9E2),
    textSecondary: Color(0xFFBFB2A7),
    accent: Color(0xFFE8906A),
    onAccent: Color(0xFF1A1715),
    outlineBase: Color(0xFFD9C9BC),
    cardFill: Color(0x08FFFFFF),
    cover1: Color(0xFF3A2C25),
    cover2: Color(0xFF6A412D),
    coverIcon: Color(0xFFF3B593),
    error: Color(0xFFFF8A80),
  );

  static AppPalette of(Brightness b) => b == Brightness.dark ? dark : light;
}

/// Static access to the active palette. [PortfolioApp] sets [current] and
/// rebuilds the whole tree whenever the theme changes.
class AppColors {
  const AppColors._();

  static AppPalette current = AppPalette.light;

  static Color get textColor => current.textColor;
  static Color get textSecondary => current.textSecondary;
  static Color get accent => current.accent;
  static Color get onAccent => current.onAccent;
  static Color get cardFill => current.cardFill;
  static Color get cover1 => current.cover1;
  static Color get cover2 => current.cover2;
  static Color get coverIcon => current.coverIcon;
  static Color get error => current.error;
  static Color get primary => current.background1;

  /// Card outline (default) / divider (pass a lower [alpha]).
  static Color outline(BuildContext context, [double alpha = .4]) =>
      current.outlineBase.withValues(
        alpha: alpha * (current.brightness == Brightness.light ? .55 : 1),
      );

  static LinearGradient get background => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [current.background1, current.background2],
    stops: const [0.5, 1],
  );
}
