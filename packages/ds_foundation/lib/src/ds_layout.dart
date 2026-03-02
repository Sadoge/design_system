import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/widgets.dart';

class DsGap extends StatelessWidget {
  const DsGap.h(this.width, {super.key, this.height}) : axis = Axis.horizontal;

  const DsGap.v(this.height, {super.key, this.width}) : axis = Axis.vertical;

  final Axis axis;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: axis == Axis.horizontal ? width : null,
      height: axis == Axis.vertical ? height : null,
    );
  }
}

abstract final class DsLayout {
  static EdgeInsets pagePadding(BuildContext context) {
    final spacing = context.dsSpacing;
    return EdgeInsets.all(spacing.lg);
  }

  static EdgeInsets cardPadding(BuildContext context) {
    final spacing = context.dsSpacing;
    return EdgeInsets.all(spacing.md);
  }

  static EdgeInsets inputPadding(BuildContext context) {
    final spacing = context.dsSpacing;
    return EdgeInsets.symmetric(
      horizontal: spacing.md,
      vertical: spacing.sm,
    );
  }
}
