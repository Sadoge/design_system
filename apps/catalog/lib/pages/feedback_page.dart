import 'package:ds_components/ds_components.dart';
import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Feedback',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'Badges and banners cover statuses, alerts, and lightweight messaging across typical app flows.',
          style: context.dsTypography.body.copyWith(
            color: context.dsColors.onSurface.withOpacity(0.72),
          ),
        ),
        SizedBox(height: spacing.lg),
        Wrap(
          spacing: spacing.md,
          runSpacing: spacing.md,
          children: const [
            _FeedbackCard(
              title: 'Badges',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  DsBadge(label: 'Draft', tone: DsBadgeTone.neutral),
                  DsBadge(
                    label: 'Synced',
                    tone: DsBadgeTone.success,
                    showDot: true,
                  ),
                  DsBadge(
                    label: 'Needs review',
                    tone: DsBadgeTone.warning,
                    icon: Icon(Icons.schedule_rounded),
                  ),
                  DsBadge(
                    label: 'Blocked',
                    tone: DsBadgeTone.danger,
                    icon: Icon(Icons.priority_high_rounded),
                  ),
                ],
              ),
            ),
            _FeedbackCard(
              title: 'Banners',
              child: Column(
                children: [
                  DsBanner(
                    title: 'New release ready',
                    message: 'Version 0.2.0 is prepared for QA review.',
                    tone: DsBannerTone.info,
                  ),
                  DsGap.v(12),
                  DsBanner(
                    title: 'All checks passed',
                    message:
                        'Golden tests and static analysis completed successfully.',
                    tone: DsBannerTone.success,
                  ),
                  DsGap.v(12),
                  DsBanner(
                    title: 'Migration needed',
                    message: 'Two screens still use legacy spacing tokens.',
                    tone: DsBannerTone.warning,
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

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 320, maxWidth: 520),
      child: DsCard(
        title: title,
        child: child,
      ),
    );
  }
}
