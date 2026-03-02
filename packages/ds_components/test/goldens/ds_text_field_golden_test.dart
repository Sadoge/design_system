import 'package:ds_components/ds_components.dart';
import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

import 'golden_test_utils.dart';

void main() {
  setUpAll(loadDsGoldenFonts);

  testGoldens('DsTextField renders light theme states', (tester) async {
    await pumpDsGolden(
      tester,
      child: const _TextFieldGoldenGrid(),
    );

    await screenMatchesGolden(tester, 'ds_text_field_light');
  });

  testGoldens('DsTextField renders brand theme large text', (tester) async {
    await pumpDsGolden(
      tester,
      variant: DsThemeVariant.brand,
      textScale: 1.6,
      child: const _TextFieldGoldenGrid(),
    );

    await screenMatchesGolden(tester, 'ds_text_field_brand_large_text');
  });
}

class _TextFieldGoldenGrid extends StatelessWidget {
  const _TextFieldGoldenGrid();

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Wrap(
      spacing: spacing.md,
      runSpacing: spacing.md,
      children: const [
        _GoldenFieldCard(
          title: 'Default',
          child: DsTextField(
            label: 'Email',
            hintText: 'name@company.com',
            helperText: 'We only use this for notifications.',
            leading: Icon(Icons.mail_outline),
          ),
        ),
        _GoldenFieldCard(
          title: 'Counter',
          child: DsTextField(
            label: 'Project name',
            helperText: 'Visible to your team.',
            maxLength: 40,
            showCounter: true,
          ),
        ),
        _GoldenFieldCard(
          title: 'Error',
          child: DsTextField(
            label: 'Password',
            errorText: 'Must include at least 8 characters.',
            trailing: Icon(Icons.error_outline),
            obscureText: true,
          ),
        ),
      ],
    );
  }
}

class _GoldenFieldCard extends StatelessWidget {
  const _GoldenFieldCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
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
