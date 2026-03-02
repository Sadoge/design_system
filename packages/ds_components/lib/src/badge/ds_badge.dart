import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

enum DsBadgeTone { neutral, info, success, warning, danger }

class DsBadge extends StatelessWidget {
  const DsBadge({
    super.key,
    required this.label,
    this.tone = DsBadgeTone.neutral,
    this.icon,
    this.showDot = false,
  });

  final String label;
  final DsBadgeTone tone;
  final Widget? icon;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final colors = context.dsColors;
    final palette = _palette(colors);

    return Semantics(
      container: true,
      label: label,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.dsSpacing.sm,
          vertical: context.dsSpacing.xxs,
        ),
        decoration: BoxDecoration(
          color: palette.background,
          borderRadius: BorderRadius.circular(context.dsRadii.pill),
          border: Border.all(color: palette.border),
        ),
        child: DefaultTextStyle(
          style: context.dsTypography.label.copyWith(
            color: palette.foreground,
            letterSpacing: 0.25,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDot) ...[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: palette.foreground,
                    borderRadius: BorderRadius.circular(context.dsRadii.pill),
                  ),
                ),
                DsGap.h(context.dsSpacing.xs),
              ],
              if (icon != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: palette.foreground,
                    size: 14,
                  ),
                  child: icon!,
                ),
                DsGap.h(context.dsSpacing.xs),
              ],
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  _BadgePalette _palette(DsColors colors) {
    final warningBase = Color.lerp(colors.primary, colors.danger, 0.45)!;
    return switch (tone) {
      DsBadgeTone.neutral => _BadgePalette(
          background: colors.onSurface.withOpacity(0.06),
          foreground: colors.onSurface.withOpacity(0.8),
          border: colors.border.withOpacity(0.85),
        ),
      DsBadgeTone.info => _BadgePalette(
          background: colors.primary.withOpacity(0.1),
          foreground: colors.primary,
          border: colors.primary.withOpacity(0.18),
        ),
      DsBadgeTone.success => _BadgePalette(
          background: colors.success.withOpacity(0.12),
          foreground: colors.success,
          border: colors.success.withOpacity(0.2),
        ),
      DsBadgeTone.warning => _BadgePalette(
          background: warningBase.withOpacity(0.12),
          foreground: warningBase,
          border: warningBase.withOpacity(0.2),
        ),
      DsBadgeTone.danger => _BadgePalette(
          background: colors.danger.withOpacity(0.12),
          foreground: colors.danger,
          border: colors.danger.withOpacity(0.2),
        ),
    };
  }
}

class _BadgePalette {
  const _BadgePalette({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;
}
