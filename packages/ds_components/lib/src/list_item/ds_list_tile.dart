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

    final tile = Material(
      color: colors.surface,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(context.dsRadii.md),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: verticalPadding,
          ),
          child: Row(
            children: [
              if (leading != null) ...[
                IconTheme(
                  data: IconThemeData(color: colors.primary, size: 20),
                  child: leading!,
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
                IconTheme(
                  data: IconThemeData(
                    color: colors.onSurface.withOpacity(0.72),
                    size: 20,
                  ),
                  child: trailing!,
                ),
              ],
            ],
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
