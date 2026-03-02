import 'package:ds_components/ds_components.dart';
import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

void _noop() {}

class SurfacesPage extends StatelessWidget {
  const SurfacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Surfaces',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'Cards and chips are the glue of most app screens: filters, summary panels, and modular content blocks.',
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
              child: DsCard(
                title: 'Filters',
                subtitle: 'Quick actions and toggles',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    DsChip(
                      label: 'All',
                      selected: true,
                    ),
                    DsChip(
                      label: 'Assigned',
                      icon: Icon(Icons.person_outline_rounded),
                    ),
                    DsChip(
                      label: 'Flagged',
                      icon: Icon(Icons.flag_outlined),
                    ),
                    DsChip(
                      label: 'Archived',
                      icon: Icon(Icons.archive_outlined),
                    ),
                  ],
                ),
                footer: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    DsButton(
                      label: 'Apply',
                      size: DsButtonSize.sm,
                      onPressed: _noop,
                    ),
                  ],
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 320, maxWidth: 420),
              child: DsCard(
                title: 'Sprint overview',
                subtitle: 'This week',
                trailing: const DsBadge(
                  label: 'Healthy',
                  tone: DsBadgeTone.success,
                  showDot: true,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const DsText(
                      '12 tasks closed, 3 in review, 1 blocked.',
                    ),
                    DsGap.v(12),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: context.dsColors.primary.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(
                                context.dsRadii.pill,
                              ),
                            ),
                            child: FractionallySizedBox(
                              widthFactor: 0.78,
                              alignment: Alignment.centerLeft,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: context.dsColors.primary,
                                  borderRadius: BorderRadius.circular(
                                    context.dsRadii.pill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                footer: Row(
                  children: [
                    const DsBadge(
                      label: 'Updated 5m ago',
                      tone: DsBadgeTone.info,
                    ),
                    const Spacer(),
                    DsButton(
                      label: 'View details',
                      variant: DsButtonVariant.ghost,
                      size: DsButtonSize.sm,
                      onPressed: _noop,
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
