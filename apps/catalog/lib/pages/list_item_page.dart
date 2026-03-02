import 'package:ds_components/ds_components.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class ListItemPage extends StatelessWidget {
  const ListItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'List Items',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'List items unify leading/trailing affordances for menus, settings, and collections.',
          style: context.dsTypography.body.copyWith(
            color: context.dsColors.onSurface.withOpacity(0.72),
          ),
        ),
        SizedBox(height: spacing.lg),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            decoration: BoxDecoration(
              color: context.dsColors.surfaceContainer,
              borderRadius: BorderRadius.circular(context.dsRadii.md),
              border: Border.all(color: context.dsColors.border),
            ),
            child: Column(
              children: const [
                DsListTile(
                  leading: Icon(Icons.layers_outlined),
                  title: 'Token sync',
                  subtitle: 'Updated 10 minutes ago',
                  trailing: Icon(Icons.chevron_right),
                ),
                Divider(height: 1),
                DsListTile(
                  dense: true,
                  leading: Icon(Icons.palette_outlined),
                  title: 'Brand palette',
                  subtitle: '6 roles changed',
                  trailing: Icon(Icons.chevron_right),
                ),
                Divider(height: 1),
                DsListTile(
                  leading: Icon(Icons.bolt_outlined),
                  title: 'Release notes',
                  subtitle: 'Ready to publish',
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
