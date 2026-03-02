import 'package:ds_components/ds_components.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class InputPage extends StatelessWidget {
  const InputPage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Inputs',
          style: context.dsTypography.headline.copyWith(
            color: context.dsColors.onSurface,
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          'Text fields keep spacing, supporting text, counters, and error semantics consistent.',
          style: context.dsTypography.body.copyWith(
            color: context.dsColors.onSurface.withOpacity(0.72),
          ),
        ),
        SizedBox(height: spacing.lg),
        Wrap(
          spacing: spacing.md,
          runSpacing: spacing.md,
          children: const [
            _InputCard(
              title: 'Default',
              child: DsTextField(
                label: 'Email',
                hintText: 'name@company.com',
                helperText: 'We only use this for release notes.',
                leading: Icon(Icons.mail_outline),
              ),
            ),
            _InputCard(
              title: 'Counter',
              child: DsTextField(
                label: 'Project',
                hintText: 'Phoenix',
                helperText: 'Visible to collaborators.',
                maxLength: 32,
                showCounter: true,
              ),
            ),
            _InputCard(
              title: 'Error',
              child: DsTextField(
                label: 'Password',
                errorText: 'Must include at least 8 characters.',
                trailing: Icon(Icons.error_outline),
                obscureText: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _InputCard extends StatelessWidget {
  const _InputCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 320, maxWidth: 380),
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
