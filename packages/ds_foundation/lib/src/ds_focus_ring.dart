import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

import 'ds_motion.dart';

class DsFocusRing extends StatefulWidget {
  const DsFocusRing({
    super.key,
    required this.child,
    this.borderRadius,
    this.enabled = true,
    this.autofocus = false,
    this.onFocusChange,
  });

  final Widget child;
  final BorderRadiusGeometry? borderRadius;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;

  @override
  State<DsFocusRing> createState() => _DsFocusRingState();
}

class _DsFocusRingState extends State<DsFocusRing> {
  bool _showFocus = false;

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ??
        BorderRadius.circular(context.dsRadii.md + context.dsSpacing.xxs);

    return FocusableActionDetector(
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      onShowFocusHighlight: (value) {
        if (_showFocus == value) {
          return;
        }
        setState(() => _showFocus = value);
        widget.onFocusChange?.call(value);
      },
      child: AnimatedContainer(
        duration: DsMotion.fast,
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: radius,
          border: _showFocus
              ? Border.all(color: context.dsColors.focus, width: 2)
              : null,
        ),
        child: widget.child,
      ),
    );
  }
}
