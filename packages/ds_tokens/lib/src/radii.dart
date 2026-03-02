import 'package:flutter/material.dart';

@immutable
class DsRadii extends ThemeExtension<DsRadii> {
  const DsRadii({
    required this.none,
    required this.sm,
    required this.md,
    required this.lg,
    required this.pill,
  });

  const DsRadii.base()
      : none = 0,
        sm = 10,
        md = 18,
        lg = 28,
        pill = 999;

  final double none;
  final double sm;
  final double md;
  final double lg;
  final double pill;

  @override
  DsRadii copyWith({
    double? none,
    double? sm,
    double? md,
    double? lg,
    double? pill,
  }) {
    return DsRadii(
      none: none ?? this.none,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      pill: pill ?? this.pill,
    );
  }

  @override
  DsRadii lerp(ThemeExtension<DsRadii>? other, double t) {
    if (other is! DsRadii) {
      return this;
    }

    return DsRadii(
      none: _lerp(none, other.none, t),
      sm: _lerp(sm, other.sm, t),
      md: _lerp(md, other.md, t),
      lg: _lerp(lg, other.lg, t),
      pill: _lerp(pill, other.pill, t),
    );
  }

  static double _lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }
}
