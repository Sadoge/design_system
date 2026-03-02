import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class TypographyPage extends StatelessWidget {
  const TypographyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Typography',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'Variant-driven text styles scale with the active accessibility controls.',
          style: context.dsTypography.body.copyWith(
            color: context.dsColors.onSurface.withOpacity(0.72),
          ),
        ),
        SizedBox(height: spacing.lg),
        Container(
          width: 640,
          padding: EdgeInsets.all(spacing.lg),
          decoration: BoxDecoration(
            color: context.dsColors.surfaceContainer,
            borderRadius: BorderRadius.circular(context.dsRadii.md),
            border: Border.all(color: context.dsColors.border),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DsText('Display', variant: DsTextVariant.display),
              DsGap.v(16),
              DsText('Headline', variant: DsTextVariant.headline),
              DsGap.v(16),
              DsText('Title', variant: DsTextVariant.title),
              DsGap.v(16),
              DsText(
                'Body copy is optimized for dense product interfaces without sacrificing readability.',
              ),
              DsGap.v(16),
              DsText(
                'Supporting label text',
                variant: DsTextVariant.label,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
