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
    final fillGradient = selected
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(colors.primaryContainer, Colors.white, 0.16) ??
                  colors.primaryContainer,
              colors.primaryContainer,
            ],
          )
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(background, Colors.white, 0.2) ?? background,
              background,
            ],
          );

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
                gradient: fillGradient,
                borderRadius: BorderRadius.circular(context.dsRadii.pill),
                border: Border.all(
                  color: selected
                      ? colors.primary.withOpacity(0.18)
                      : colors.border.withOpacity(0.8),
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: colors.primary.withOpacity(0.12),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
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
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: foreground.withOpacity(0.08),
                          borderRadius:
                              BorderRadius.circular(context.dsRadii.pill),
                        ),
                        child: IconTheme(
                          data: IconThemeData(
                            color: foreground,
                            size: 14,
                          ),
                          child: icon!,
                        ),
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
