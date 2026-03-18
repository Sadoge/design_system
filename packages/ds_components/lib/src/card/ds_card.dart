import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class DsCard extends StatelessWidget {
  const DsCard({
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    required this.child,
    this.footer,
  });

  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;
    final colors = context.dsColors;

    return Semantics(
      container: true,
      child: Container(
        padding: EdgeInsets.all(spacing.md),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(colors.surfaceContainer, Colors.white, 0.24) ??
                  colors.surfaceContainer,
              Color.lerp(colors.surface, colors.primary, 0.04) ??
                  colors.surface,
            ],
          ),
          borderRadius: BorderRadius.circular(context.dsRadii.md),
          border: Border.all(color: colors.border.withOpacity(0.9)),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withOpacity(0.06),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colors.primary,
                    colors.success,
                  ],
                ),
                borderRadius: BorderRadius.circular(context.dsRadii.pill),
              ),
            ),
            if (title != null ||
                subtitle != null ||
                leading != null ||
                trailing != null)
              DsGap.v(spacing.md),
            if (title != null ||
                subtitle != null ||
                leading != null ||
                trailing != null) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (leading != null) ...[
                    leading!,
                    DsGap.h(spacing.sm),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (title != null)
                          DsText(title!, variant: DsTextVariant.title),
                        if (subtitle != null) ...[
                          DsGap.v(spacing.xxs),
                          DsText(
                            subtitle!,
                            variant: DsTextVariant.bodySmall,
                            color: colors.onSurface.withOpacity(0.7),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailing != null) ...[
                    DsGap.h(spacing.sm),
                    trailing!,
                  ],
                ],
              ),
              DsGap.v(spacing.md),
            ],
            child,
            if (footer != null) ...[
              DsGap.v(spacing.md),
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: spacing.sm),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: colors.border.withOpacity(0.55),
                    ),
                  ),
                ),
                child: footer!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
