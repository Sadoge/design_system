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
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.all(spacing.lg),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(colors.surfaceContainer, Colors.white, 0.18) ??
                    colors.surfaceContainer,
                colors.surface,
              ],
            ),
            borderRadius: BorderRadius.circular(context.dsRadii.lg),
            border: Border.all(color: colors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.16),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(spacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(spacing.sm),
                  decoration: BoxDecoration(
                    color: colors.primary.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(context.dsRadii.md),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius:
                              BorderRadius.circular(context.dsRadii.pill),
                        ),
                      ),
                      SizedBox(width: spacing.xs),
                      if (title != null)
                        DsText(title!, variant: DsTextVariant.title)
                      else
                        DsText(
                          'Dialog',
                          variant: DsTextVariant.title,
                        ),
                    ],
                  ),
                ),
                DsGap.v(spacing.md),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(spacing.md),
                  decoration: BoxDecoration(
                    color: colors.surface.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(context.dsRadii.md),
                    border: Border.all(color: colors.border.withOpacity(0.6)),
                  ),
                  child: body,
                ),
                DsGap.v(spacing.lg),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(top: spacing.sm),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: colors.border.withOpacity(0.5),
                      ),
                    ),
                  ),
                  child: Wrap(
                    spacing: spacing.sm,
                    runSpacing: spacing.sm,
                    alignment: WrapAlignment.end,
                    children: actions,
                  ),
                ),
              ],
            ),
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
    barrierColor: Colors.black.withOpacity(0.5),
    builder: (context) {
      return DsDialog(
        title: title,
        body: body,
        actions: actions,
      );
    },
  );
}
