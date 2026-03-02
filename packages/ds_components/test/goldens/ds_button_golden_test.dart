import 'package:ds_components/ds_components.dart';
import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

import 'golden_test_utils.dart';

void _noop() {}

void main() {
  setUpAll(loadDsGoldenFonts);

  testGoldens('DsButton renders light theme states', (tester) async {
    await pumpDsGolden(
      tester,
      child: const _ButtonGoldenGrid(),
    );

    await screenMatchesGolden(tester, 'ds_button_light');
  });

  testGoldens('DsButton renders dark theme large text', (tester) async {
    await pumpDsGolden(
      tester,
      variant: DsThemeVariant.dark,
      textScale: 1.8,
      child: const _ButtonGoldenGrid(),
    );

    await screenMatchesGolden(tester, 'ds_button_dark_large_text');
  });
}

class _ButtonGoldenGrid extends StatelessWidget {
  const _ButtonGoldenGrid();

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Wrap(
      spacing: spacing.md,
      runSpacing: spacing.md,
      children: [
        _GoldenCard(
          title: 'Filled',
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DsButton(label: 'Primary', onPressed: _noop),
              DsGap.v(12),
              DsButton(label: 'Loading', isLoading: true, onPressed: _noop),
              DsGap.v(12),
              DsButton(label: 'Disabled'),
            ],
          ),
        ),
        _GoldenCard(
          title: 'Tonal',
          child: DsButton(
            label: 'Save changes',
            variant: DsButtonVariant.tonal,
            icon: Icon(Icons.save_outlined),
            onPressed: _noop,
          ),
        ),
        _GoldenCard(
          title: 'Outline',
          child: DsButton(
            label: 'Secondary',
            variant: DsButtonVariant.outline,
            onPressed: _noop,
          ),
        ),
        _GoldenCard(
          title: 'Ghost',
          child: DsButton(
            label: 'Dismiss',
            variant: DsButtonVariant.ghost,
            onPressed: _noop,
          ),
        ),
        _GoldenCard(
          title: 'Icon only',
          child: DsButton(
            iconOnly: true,
            label: 'Favorite',
            semanticLabel: 'Favorite',
            icon: Icon(Icons.favorite_border),
            variant: DsButtonVariant.outline,
            onPressed: _noop,
          ),
        ),
      ],
    );
  }
}

class _GoldenCard extends StatelessWidget {
  const _GoldenCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: EdgeInsets.all(context.dsSpacing.md),
      decoration: BoxDecoration(
        color: context.dsColors.surfaceContainer,
        borderRadius: BorderRadius.circular(context.dsRadii.md),
        border: Border.all(color: context.dsColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          DsText(title, variant: DsTextVariant.label),
          DsGap.v(context.dsSpacing.sm),
          child,
        ],
      ),
    );
  }
}
