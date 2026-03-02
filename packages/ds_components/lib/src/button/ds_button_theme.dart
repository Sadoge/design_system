import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

enum DsButtonVariant { filled, tonal, outline, ghost }

enum DsButtonSize { sm, md, lg }

@immutable
class DsButtonTokens {
  const DsButtonTokens({
    required this.background,
    required this.foreground,
    required this.borderColor,
    required this.height,
    required this.padding,
    required this.iconSize,
  });

  final Color background;
  final Color foreground;
  final Color borderColor;
  final double height;
  final EdgeInsets padding;
  final double iconSize;

  bool get hasBorder => borderColor.opacity > 0;
}

abstract final class DsButtonThemeData {
  static DsButtonTokens resolve(
    BuildContext context, {
    required DsButtonVariant variant,
    required DsButtonSize size,
    required bool enabled,
  }) {
    final colors = context.dsColors;
    final onSurfaceMuted = colors.onSurface.withOpacity(enabled ? 0.72 : 0.38);
    final disabledFill = colors.onSurface.withOpacity(0.12);
    final disabledBorder = colors.onSurface.withOpacity(0.18);

    final (height, padding, iconSize) = switch (size) {
      DsButtonSize.sm => (
          36.0,
          const EdgeInsets.symmetric(horizontal: 12),
          18.0
        ),
      DsButtonSize.md => (
          44.0,
          const EdgeInsets.symmetric(horizontal: 16),
          20.0
        ),
      DsButtonSize.lg => (
          52.0,
          const EdgeInsets.symmetric(horizontal: 20),
          22.0
        ),
    };

    if (!enabled) {
      return DsButtonTokens(
        background: variant == DsButtonVariant.outline ||
                variant == DsButtonVariant.ghost
            ? Colors.transparent
            : disabledFill,
        foreground: onSurfaceMuted,
        borderColor: variant == DsButtonVariant.outline
            ? disabledBorder
            : Colors.transparent,
        height: height,
        padding: padding,
        iconSize: iconSize,
      );
    }

    return switch (variant) {
      DsButtonVariant.filled => DsButtonTokens(
          background: colors.primary,
          foreground: colors.onPrimary,
          borderColor: Colors.transparent,
          height: height,
          padding: padding,
          iconSize: iconSize,
        ),
      DsButtonVariant.tonal => DsButtonTokens(
          background: colors.primaryContainer,
          foreground: colors.onPrimaryContainer,
          borderColor: Colors.transparent,
          height: height,
          padding: padding,
          iconSize: iconSize,
        ),
      DsButtonVariant.outline => DsButtonTokens(
          background: Colors.transparent,
          foreground: colors.onSurface,
          borderColor: colors.border,
          height: height,
          padding: padding,
          iconSize: iconSize,
        ),
      DsButtonVariant.ghost => DsButtonTokens(
          background: Colors.transparent,
          foreground: colors.primary,
          borderColor: Colors.transparent,
          height: height,
          padding: padding,
          iconSize: iconSize,
        ),
    };
  }
}
