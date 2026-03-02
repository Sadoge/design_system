import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

enum DsTextVariant {
  display,
  headline,
  title,
  body,
  bodySmall,
  label,
  button,
}

class DsText extends StatelessWidget {
  const DsText(
    this.data, {
    super.key,
    this.variant = DsTextVariant.body,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.semanticsLabel,
    this.style,
  });

  final String data;
  final DsTextVariant variant;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final String? semanticsLabel;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final typography = context.dsTypography;
    final baseStyle = switch (variant) {
      DsTextVariant.display => typography.display,
      DsTextVariant.headline => typography.headline,
      DsTextVariant.title => typography.title,
      DsTextVariant.body => typography.body,
      DsTextVariant.bodySmall => typography.bodySmall,
      DsTextVariant.label => typography.label,
      DsTextVariant.button => typography.button,
    };

    final textScaler =
        MediaQuery.maybeOf(context)?.textScaler ?? TextScaler.noScaling;

    return Text(
      data,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      semanticsLabel: semanticsLabel,
      textScaler: textScaler,
      style: baseStyle
          .copyWith(color: color ?? context.dsColors.onSurface)
          .merge(style),
    );
  }
}
