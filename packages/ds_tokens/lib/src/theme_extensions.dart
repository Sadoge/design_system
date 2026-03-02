import 'package:flutter/material.dart';

import 'colors.dart';
import 'radii.dart';
import 'spacing.dart';
import 'typography.dart';

extension DsThemeContextExtension on BuildContext {
  DsColors get dsColors => Theme.of(this).dsColors;
  DsSpacing get dsSpacing => Theme.of(this).dsSpacing;
  DsRadii get dsRadii => Theme.of(this).dsRadii;
  DsTypography get dsTypography => Theme.of(this).dsTypography;
}

extension DsThemeDataExtension on ThemeData {
  DsColors get dsColors => extension<DsColors>() ?? DsColors.light();
  DsSpacing get dsSpacing => extension<DsSpacing>() ?? const DsSpacing.base();
  DsRadii get dsRadii => extension<DsRadii>() ?? const DsRadii.base();
  DsTypography get dsTypography =>
      extension<DsTypography>() ?? DsTypography.base();
}
