import 'package:flutter/material.dart';

import 'colors.dart';
import 'radii.dart';
import 'spacing.dart';
import 'typography.dart';

enum DsThemeVariant { light, dark, brand }

class DsTheme extends StatelessWidget {
  const DsTheme({
    super.key,
    required this.child,
    this.variant = DsThemeVariant.light,
    this.highContrast = false,
  });

  final Widget child;
  final DsThemeVariant variant;
  final bool highContrast;

  static ThemeData themeData({
    DsThemeVariant variant = DsThemeVariant.light,
    bool highContrast = false,
  }) {
    final brightness =
        variant == DsThemeVariant.dark ? Brightness.dark : Brightness.light;
    final colors = switch (variant) {
      DsThemeVariant.light => DsColors.light(highContrast: highContrast),
      DsThemeVariant.dark => DsColors.dark(highContrast: highContrast),
      DsThemeVariant.brand => DsColors.brand(highContrast: highContrast),
    };
    final spacing = const DsSpacing.base();
    final radii = const DsRadii.base();
    final typography = DsTypography.base();

    final seeded = ColorScheme.fromSeed(
      seedColor: colors.primary,
      brightness: brightness,
    );

    final colorScheme = seeded.copyWith(
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,
      secondary: colors.primaryContainer,
      onSecondary: colors.onPrimaryContainer,
      surface: colors.surface,
      onSurface: colors.onSurface,
      outline: colors.border,
      error: colors.danger,
      onError: colors.onDanger,
      tertiary: colors.success,
      onTertiary: colors.onSuccess,
      surfaceTint: colors.primary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.surface,
      canvasColor: colors.surface,
      splashFactory: InkRipple.splashFactory,
      visualDensity: VisualDensity.standard,
      textTheme: typography.toTextTheme(colors.onSurface),
      extensions: <ThemeExtension<dynamic>>[
        colors,
        spacing,
        radii,
        typography,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: themeData(variant: variant, highContrast: highContrast),
      child: child,
    );
  }
}
