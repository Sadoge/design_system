import 'package:ds_components/ds_components.dart';
import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class DialogPage extends StatelessWidget {
  const DialogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dialogs',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'Dialogs share the same semantic structure and action treatment across themes.',
          style: context.dsTypography.body.copyWith(
            color: context.dsColors.onSurface.withOpacity(0.72),
          ),
        ),
        SizedBox(height: spacing.lg),
        Wrap(
          spacing: spacing.md,
          runSpacing: spacing.md,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 320, maxWidth: 420),
              child: Container(
                padding: EdgeInsets.all(spacing.md),
                decoration: BoxDecoration(
                  color: context.dsColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(context.dsRadii.md),
                  border: Border.all(color: context.dsColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Confirmation dialog',
                      style: context.dsTypography.label.copyWith(
                        color: context.dsColors.onSurface,
                      ),
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      'Use for medium-stakes decisions that need a clear primary and secondary action.',
                      style: context.dsTypography.bodySmall.copyWith(
                        color: context.dsColors.onSurface.withOpacity(0.72),
                      ),
                    ),
                    SizedBox(height: spacing.md),
                    DsButton(
                      label: 'Open dialog',
                      onPressed: () {
                        showDsDialog<void>(
                          context: context,
                          title: 'Publish tokens',
                          body: const DsText(
                            'This will update the token package version and regenerate theme consumers.',
                          ),
                          actions: [
                            DsButton(
                              label: 'Cancel',
                              variant: DsButtonVariant.ghost,
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            DsButton(
                              label: 'Publish',
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
