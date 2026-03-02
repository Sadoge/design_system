import 'package:ds_components/ds_components.dart';
import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

void _noop() {}

class ButtonPage extends StatelessWidget {
  const ButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Buttons',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'Variants, sizes, loading states, and icon-only affordances.',
          style: context.dsTypography.body.copyWith(
            color: context.dsColors.onSurface.withOpacity(0.72),
          ),
        ),
        SizedBox(height: spacing.lg),
        Wrap(
          spacing: spacing.md,
          runSpacing: spacing.md,
          children: [
            _ButtonCard(
              title: 'Variants',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsButton(label: 'Filled', onPressed: _noop),
                  DsGap.v(12),
                  DsButton(
                    label: 'Tonal',
                    variant: DsButtonVariant.tonal,
                    onPressed: _noop,
                  ),
                  DsGap.v(12),
                  DsButton(
                    label: 'Outline',
                    variant: DsButtonVariant.outline,
                    onPressed: _noop,
                  ),
                  DsGap.v(12),
                  DsButton(
                    label: 'Ghost',
                    variant: DsButtonVariant.ghost,
                    onPressed: _noop,
                  ),
                ],
              ),
            ),
            _ButtonCard(
              title: 'Sizes',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsButton(
                    label: 'Small',
                    size: DsButtonSize.sm,
                    onPressed: _noop,
                  ),
                  DsGap.v(12),
                  DsButton(
                    label: 'Medium',
                    size: DsButtonSize.md,
                    onPressed: _noop,
                  ),
                  DsGap.v(12),
                  DsButton(
                    label: 'Large',
                    size: DsButtonSize.lg,
                    onPressed: _noop,
                  ),
                ],
              ),
            ),
            _ButtonCard(
              title: 'States',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DsButton(
                    label: 'Loading',
                    isLoading: true,
                    onPressed: _noop,
                  ),
                  DsGap.v(12),
                  DsButton(
                    label: 'Disabled',
                    onPressed: null,
                  ),
                  DsGap.v(12),
                  DsButton(
                    iconOnly: true,
                    label: 'Favorite',
                    semanticLabel: 'Favorite',
                    icon: Icon(Icons.favorite_border),
                    variant: DsButtonVariant.outline,
                    onPressed: _noop,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ButtonCard extends StatelessWidget {
  const _ButtonCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 260, maxWidth: 320),
      child: Container(
        padding: EdgeInsets.all(context.dsSpacing.md),
        decoration: BoxDecoration(
          color: context.dsColors.surfaceContainer,
          borderRadius: BorderRadius.circular(context.dsRadii.md),
          border: Border.all(color: context.dsColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.dsTypography.label.copyWith(
                color: context.dsColors.onSurface,
              ),
            ),
            SizedBox(height: context.dsSpacing.sm),
            child,
          ],
        ),
      ),
    );
  }
}
