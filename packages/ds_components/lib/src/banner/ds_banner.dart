import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

import '../button/ds_button.dart';
import '../button/ds_button_theme.dart';

enum DsBannerTone { info, success, warning, danger }

class DsBanner extends StatelessWidget {
  const DsBanner({
    super.key,
    required this.title,
    required this.message,
    this.tone = DsBannerTone.info,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String message;
  final DsBannerTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.dsColors;
    final palette = _palette(colors);

    return Semantics(
      container: true,
      liveRegion: tone == DsBannerTone.danger,
      child: Container(
        padding: EdgeInsets.all(context.dsSpacing.md),
        decoration: BoxDecoration(
          color: palette.background,
          borderRadius: BorderRadius.circular(context.dsRadii.md),
          border: Border.all(color: palette.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 4,
              height: 52,
              decoration: BoxDecoration(
                color: palette.foreground,
                borderRadius: BorderRadius.circular(context.dsRadii.pill),
              ),
            ),
            DsGap.h(context.dsSpacing.sm),
            Icon(
              _iconForTone(),
              size: 20,
              color: palette.foreground,
            ),
            DsGap.h(context.dsSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsText(
                    title,
                    variant: DsTextVariant.label,
                    color: palette.foreground,
                  ),
                  DsGap.v(context.dsSpacing.xxs),
                  DsText(
                    message,
                    variant: DsTextVariant.bodySmall,
                    color: palette.foreground.withOpacity(0.88),
                  ),
                ],
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              DsGap.h(context.dsSpacing.sm),
              DsButton(
                label: actionLabel!,
                size: DsButtonSize.sm,
                variant: DsButtonVariant.ghost,
                onPressed: onAction,
              ),
            ],
          ],
        ),
      ),
    );
  }

  _BannerPalette _palette(DsColors colors) {
    final warningBase = Color.lerp(colors.primary, colors.danger, 0.45)!;
    return switch (tone) {
      DsBannerTone.info => _BannerPalette(
          background: colors.primary.withOpacity(0.08),
          foreground: colors.primary,
          border: colors.primary.withOpacity(0.16),
        ),
      DsBannerTone.success => _BannerPalette(
          background: colors.success.withOpacity(0.1),
          foreground: colors.success,
          border: colors.success.withOpacity(0.18),
        ),
      DsBannerTone.warning => _BannerPalette(
          background: warningBase.withOpacity(0.1),
          foreground: warningBase,
          border: warningBase.withOpacity(0.18),
        ),
      DsBannerTone.danger => _BannerPalette(
          background: colors.danger.withOpacity(0.1),
          foreground: colors.danger,
          border: colors.danger.withOpacity(0.18),
        ),
    };
  }

  IconData _iconForTone() {
    return switch (tone) {
      DsBannerTone.info => Icons.info_outline_rounded,
      DsBannerTone.success => Icons.check_circle_outline_rounded,
      DsBannerTone.warning => Icons.warning_amber_rounded,
      DsBannerTone.danger => Icons.error_outline_rounded,
    };
  }
}

class _BannerPalette {
  const _BannerPalette({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;
}
