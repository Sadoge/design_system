import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class DsListTile extends StatelessWidget {
  const DsListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.dense = false,
  });

  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;
    final colors = context.dsColors;
    final verticalPadding = dense ? spacing.sm : spacing.md;
    final radius = BorderRadius.circular(context.dsRadii.md);

    final tile = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(colors.surfaceContainer, Colors.white, 0.22) ??
                    colors.surfaceContainer,
                Color.lerp(colors.surface, colors.primary, 0.035) ??
                    colors.surface,
              ],
            ),
            borderRadius: radius,
            border: Border.all(color: colors.border.withOpacity(0.9)),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withOpacity(0.06),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.md,
              vertical: verticalPadding,
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: dense ? 30 : 40,
                  decoration: BoxDecoration(
                    color: colors.primary.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(context.dsRadii.pill),
                  ),
                ),
                DsGap.h(spacing.sm),
                if (leading != null) ...[
                  Container(
                    width: dense ? 34 : 40,
                    height: dense ? 34 : 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colors.primary.withOpacity(0.18),
                          colors.primary.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(context.dsRadii.sm),
                    ),
                    child: IconTheme(
                      data: IconThemeData(color: colors.primary, size: 20),
                      child: leading!,
                    ),
                  ),
                  DsGap.h(spacing.sm),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DsText(title, variant: DsTextVariant.body),
                      if (subtitle != null) ...[
                        DsGap.v(spacing.xxs),
                        DsText(
                          subtitle!,
                          variant: DsTextVariant.bodySmall,
                          color: colors.onSurface.withOpacity(0.72),
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  DsGap.h(spacing.sm),
                  Container(
                    width: dense ? 32 : 36,
                    height: dense ? 32 : 36,
                    decoration: BoxDecoration(
                      color: colors.onSurface.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(context.dsRadii.sm),
                    ),
                    child: IconTheme(
                      data: IconThemeData(
                        color: colors.onSurface.withOpacity(0.72),
                        size: 20,
                      ),
                      child: trailing!,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    return Semantics(
      container: true,
      button: onTap != null,
      enabled: onTap != null,
      child: onTap == null
          ? tile
          : DsFocusRing(
              borderRadius: BorderRadius.circular(context.dsRadii.md + 2),
              child: tile,
            ),
    );
  }
}
