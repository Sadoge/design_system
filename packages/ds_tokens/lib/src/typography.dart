import 'package:flutter/material.dart';

@immutable
class DsTypography extends ThemeExtension<DsTypography> {
  const DsTypography({
    required this.display,
    required this.headline,
    required this.title,
    required this.body,
    required this.bodySmall,
    required this.label,
    required this.button,
  });

  factory DsTypography.base() {
    return const DsTypography(
      display: TextStyle(
        fontSize: 36,
        height: 1.15,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      headline: TextStyle(
        fontSize: 28,
        height: 1.2,
        fontWeight: FontWeight.w700,
      ),
      title: TextStyle(
        fontSize: 20,
        height: 1.3,
        fontWeight: FontWeight.w600,
      ),
      body: TextStyle(
        fontSize: 16,
        height: 1.5,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        height: 1.45,
        fontWeight: FontWeight.w400,
      ),
      label: TextStyle(
        fontSize: 12,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      button: TextStyle(
        fontSize: 15,
        height: 1.2,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  final TextStyle display;
  final TextStyle headline;
  final TextStyle title;
  final TextStyle body;
  final TextStyle bodySmall;
  final TextStyle label;
  final TextStyle button;

  TextTheme toTextTheme(Color color) {
    return TextTheme(
      displayLarge: display.copyWith(color: color),
      headlineMedium: headline.copyWith(color: color),
      titleLarge: title.copyWith(color: color),
      bodyLarge: body.copyWith(color: color),
      bodyMedium: bodySmall.copyWith(color: color),
      labelMedium: label.copyWith(color: color),
    );
  }

  @override
  DsTypography copyWith({
    TextStyle? display,
    TextStyle? headline,
    TextStyle? title,
    TextStyle? body,
    TextStyle? bodySmall,
    TextStyle? label,
    TextStyle? button,
  }) {
    return DsTypography(
      display: display ?? this.display,
      headline: headline ?? this.headline,
      title: title ?? this.title,
      body: body ?? this.body,
      bodySmall: bodySmall ?? this.bodySmall,
      label: label ?? this.label,
      button: button ?? this.button,
    );
  }

  @override
  DsTypography lerp(ThemeExtension<DsTypography>? other, double t) {
    if (other is! DsTypography) {
      return this;
    }

    return DsTypography(
      display: TextStyle.lerp(display, other.display, t) ?? display,
      headline: TextStyle.lerp(headline, other.headline, t) ?? headline,
      title: TextStyle.lerp(title, other.title, t) ?? title,
      body: TextStyle.lerp(body, other.body, t) ?? body,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t) ?? bodySmall,
      label: TextStyle.lerp(label, other.label, t) ?? label,
      button: TextStyle.lerp(button, other.button, t) ?? button,
    );
  }
}
