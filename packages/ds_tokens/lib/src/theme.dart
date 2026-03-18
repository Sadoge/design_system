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
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colors.onSurface,
        titleTextStyle: typography.title.copyWith(color: colors.onSurface),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border.withOpacity(0.8),
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radii.md),
        ),
        iconColor: colors.primary,
        textColor: colors.onSurface,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          padding: WidgetStateProperty.all(
            EdgeInsets.symmetric(
              horizontal: spacing.sm,
              vertical: spacing.xs,
            ),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radii.pill),
            ),
          ),
          side: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return BorderSide(
              color: selected ? colors.primary : colors.border,
            );
          }),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return selected ? colors.primaryContainer : colors.surfaceContainer;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return selected ? colors.onPrimaryContainer : colors.onSurface;
          }),
        ),
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primary.withOpacity(0.35);
          }
          return colors.border.withOpacity(0.6);
        }),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return colors.surfaceContainer;
        }),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colors.primary,
        inactiveTrackColor: colors.border.withOpacity(0.55),
        thumbColor: colors.primary,
        overlayColor: colors.primary.withOpacity(0.12),
        trackHeight: 4,
      ),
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
