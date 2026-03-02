import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class DsChip extends StatelessWidget {
  const DsChip({
    super.key,
    required this.label,
    this.icon,
    this.selected = false,
    this.onPressed,
    this.enabled = true,
  });

  final String label;
  final Widget? icon;
  final bool selected;
  final VoidCallback? onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.dsColors;
    final isInteractive = enabled && onPressed != null;
    final foreground = selected
        ? colors.onPrimaryContainer
        : colors.onSurface.withOpacity(enabled ? 0.82 : 0.42);
    final background = selected
        ? colors.primaryContainer
        : colors.surfaceContainer.withOpacity(enabled ? 0.9 : 0.55);

    return Semantics(
      button: true,
      selected: selected,
      enabled: isInteractive,
      label: label,
      child: DsFocusRing(
        enabled: isInteractive,
        borderRadius: BorderRadius.circular(context.dsRadii.pill),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isInteractive ? onPressed : null,
            borderRadius: BorderRadius.circular(context.dsRadii.pill),
            child: AnimatedContainer(
              duration: DsMotion.fast,
              curve: DsMotion.standardCurve,
              padding: EdgeInsets.symmetric(
                horizontal: context.dsSpacing.sm,
                vertical: context.dsSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(context.dsRadii.pill),
                border: Border.all(
                  color: selected
                      ? colors.primary.withOpacity(0.18)
                      : colors.border.withOpacity(0.8),
                ),
              ),
              child: DefaultTextStyle(
                style: context.dsTypography.label.copyWith(
                  color: foreground,
                  letterSpacing: 0.2,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      IconTheme(
                        data: IconThemeData(
                          color: foreground,
                          size: 16,
                        ),
                        child: icon!,
                      ),
                      DsGap.h(context.dsSpacing.xs),
                    ],
                    Text(label),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
