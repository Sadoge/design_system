import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

import 'ds_button_theme.dart';

class DsButton extends StatelessWidget {
  const DsButton({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.variant = DsButtonVariant.filled,
    this.size = DsButtonSize.md,
    this.isLoading = false,
    this.iconOnly = false,
    this.expand = false,
    this.semanticLabel,
  })  : assert(!iconOnly || icon != null),
        assert(!iconOnly || semanticLabel != null || label != null);

  final String? label;
  final Widget? icon;
  final VoidCallback? onPressed;
  final DsButtonVariant variant;
  final DsButtonSize size;
  final bool isLoading;
  final bool iconOnly;
  final bool expand;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final isInteractive = onPressed != null && !isLoading;
    final useEnabledStyling = onPressed != null;
    final tokens = DsButtonThemeData.resolve(
      context,
      variant: variant,
      size: size,
      enabled: useEnabledStyling,
    );
    final radius = BorderRadius.circular(context.dsRadii.pill);
    final child = _buildChild(context, tokens.foreground, tokens.iconSize);

    final button = Semantics(
      button: true,
      enabled: isInteractive,
      label: semanticLabel ?? (iconOnly ? label : null),
      excludeSemantics: semanticLabel != null || iconOnly,
      child: DsFocusRing(
        enabled: isInteractive,
        borderRadius: radius,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: isInteractive ? onPressed : null,
            child: AnimatedContainer(
              duration: DsMotion.fast,
              curve: DsMotion.standardCurve,
              constraints: BoxConstraints(
                minHeight: tokens.height,
                minWidth: iconOnly ? tokens.height : 0,
              ),
              padding: iconOnly
                  ? EdgeInsets.zero
                  : tokens.padding.add(
                      EdgeInsets.symmetric(vertical: context.dsSpacing.xs),
                    ),
              decoration: BoxDecoration(
                color: tokens.background,
                borderRadius: radius,
                border: tokens.hasBorder
                    ? Border.all(color: tokens.borderColor, width: 1)
                    : null,
              ),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );

    if (expand) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }

  Widget _buildChild(BuildContext context, Color foreground, double iconSize) {
    if (isLoading) {
      return SizedBox(
        width: iconSize,
        height: iconSize,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(foreground),
        ),
      );
    }

    final visibleLabel = label ?? '';
    final text = DefaultTextStyle(
      style: context.dsTypography.button.copyWith(color: foreground),
      child: Text(
        visibleLabel,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    return IconTheme.merge(
      data: IconThemeData(color: foreground, size: iconSize),
      child: iconOnly
          ? Center(child: icon)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) icon!,
                if (icon != null && label != null)
                  DsGap.h(context.dsSpacing.xs),
                if (label != null) Flexible(child: text),
              ],
            ),
    );
  }
}
