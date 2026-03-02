import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class DsDialog extends StatelessWidget {
  const DsDialog({
    super.key,
    this.title,
    required this.body,
    required this.actions,
  });

  final String? title;
  final Widget body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final spacing = context.dsSpacing;
    final colors = context.dsColors;

    return Semantics(
      namesRoute: true,
      label: title ?? 'Dialog',
      child: Dialog(
        backgroundColor: colors.surface,
        insetPadding: EdgeInsets.all(spacing.lg),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.dsRadii.lg),
          side: BorderSide(color: colors.border),
        ),
        child: Padding(
          padding: EdgeInsets.all(spacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null) ...[
                DsText(title!, variant: DsTextVariant.title),
                DsGap.v(spacing.sm),
              ],
              body,
              DsGap.v(spacing.lg),
              Wrap(
                spacing: spacing.sm,
                runSpacing: spacing.sm,
                alignment: WrapAlignment.end,
                children: actions,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<T?> showDsDialog<T>({
  required BuildContext context,
  String? title,
  required Widget body,
  required List<Widget> actions,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) {
      return DsDialog(
        title: title,
        body: body,
        actions: actions,
      );
    },
  );
}
