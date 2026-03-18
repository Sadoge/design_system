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
    final background = useEnabledStyling ? _backgroundGradient(context) : null;
    final backgroundColor =
        _backgroundColor(context, tokens, useEnabledStyling);
    final borderColor = _borderColor(context, tokens, useEnabledStyling);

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
                gradient: background,
                color: background == null ? backgroundColor : null,
                borderRadius: radius,
                border: Border.all(color: borderColor),
                boxShadow: _shadows(context, useEnabledStyling),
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
      style: context.dsTypography.button.copyWith(
        color: foreground,
        letterSpacing: 0.2,
      ),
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
                if (icon != null)
                  _ButtonIconBadge(
                    color: foreground.withOpacity(
                      variant == DsButtonVariant.filled ? 0.2 : 0.12,
                    ),
                    iconSize: iconSize,
                    child: icon!,
                  ),
                if (icon != null && label != null)
                  DsGap.h(context.dsSpacing.xs),
                if (label != null) Flexible(child: text),
              ],
            ),
    );
  }

  Gradient? _backgroundGradient(BuildContext context) {
    final colors = context.dsColors;
    return switch (variant) {
      DsButtonVariant.filled => LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(colors.primary, Colors.white, 0.12) ?? colors.primary,
            Color.lerp(colors.primary, Colors.black, 0.06) ?? colors.primary,
          ],
        ),
      DsButtonVariant.tonal => LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(colors.primaryContainer, Colors.white, 0.08) ??
                colors.primaryContainer,
            Color.lerp(colors.primaryContainer, colors.primary, 0.04) ??
                colors.primaryContainer,
          ],
        ),
      DsButtonVariant.outline => null,
      DsButtonVariant.ghost => null,
    };
  }

  Color _backgroundColor(
    BuildContext context,
    DsButtonTokens tokens,
    bool enabled,
  ) {
    if (!enabled) {
      return tokens.background;
    }

    return switch (variant) {
      DsButtonVariant.filled => tokens.background,
      DsButtonVariant.tonal => tokens.background,
      DsButtonVariant.outline => Color.alphaBlend(
          context.dsColors.primary.withOpacity(0.018),
          context.dsColors.surface,
        ),
      DsButtonVariant.ghost => context.dsColors.primary.withOpacity(0.06),
    };
  }

  Color _borderColor(
    BuildContext context,
    DsButtonTokens tokens,
    bool enabled,
  ) {
    if (!enabled) {
      return tokens.hasBorder
          ? tokens.borderColor
          : context.dsColors.onSurface.withOpacity(0.06);
    }

    return switch (variant) {
      DsButtonVariant.filled => Colors.white.withOpacity(0.08),
      DsButtonVariant.tonal => context.dsColors.primary.withOpacity(0.08),
      DsButtonVariant.outline => context.dsColors.border.withOpacity(0.9),
      DsButtonVariant.ghost => context.dsColors.primary.withOpacity(0.12),
    };
  }

  List<BoxShadow>? _shadows(BuildContext context, bool enabled) {
    if (!enabled) {
      return null;
    }

    final shadowColor = switch (variant) {
      DsButtonVariant.filled => context.dsColors.primary.withOpacity(0.22),
      DsButtonVariant.tonal => context.dsColors.primary.withOpacity(0.12),
      DsButtonVariant.outline => Colors.black.withOpacity(0.04),
      DsButtonVariant.ghost => context.dsColors.primary.withOpacity(0.05),
    };

    return [
      BoxShadow(
        color: shadowColor,
        blurRadius: variant == DsButtonVariant.filled ? 18 : 10,
        offset: variant == DsButtonVariant.filled
            ? const Offset(0, 8)
            : const Offset(0, 4),
      ),
    ];
  }
}

class _ButtonIconBadge extends StatelessWidget {
  const _ButtonIconBadge({
    required this.color,
    required this.iconSize,
    required this.child,
  });

  final Color color;
  final double iconSize;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: iconSize + 12,
      height: iconSize + 12,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(context.dsRadii.md),
        border: Border.all(
          color: color.withOpacity(0.35),
        ),
      ),
      child: Center(child: child),
    );
  }
}
