import 'package:ds_foundation/ds_foundation.dart';
import 'package:ds_tokens/ds_tokens.dart';
import 'package:flutter/material.dart';

class DsTextField extends StatefulWidget {
  const DsTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.leading,
    this.trailing,
    this.maxLength,
    this.showCounter = false,
    this.maxLines = 1,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.onChanged,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final Widget? leading;
  final Widget? trailing;
  final int? maxLength;
  final bool showCounter;
  final int maxLines;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  @override
  State<DsTextField> createState() => _DsTextFieldState();
}

class _DsTextFieldState extends State<DsTextField> {
  late TextEditingController _controller;
  late bool _ownsController;
  late FocusNode _focusNode;
  late bool _ownsFocusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _configureController(initial: true);
    _configureFocusNode(initial: true);
  }

  @override
  void didUpdateWidget(covariant DsTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _teardownController();
      _configureController();
    }
    if (oldWidget.focusNode != widget.focusNode) {
      _teardownFocusNode();
      _configureFocusNode();
    }
  }

  void _configureController({bool initial = false}) {
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_handleControllerChanged);
    if (!initial) {
      setState(() {});
    }
  }

  void _configureFocusNode({bool initial = false}) {
    _ownsFocusNode = widget.focusNode == null;
    _focusNode = widget.focusNode ?? FocusNode();
    _isFocused = _focusNode.hasFocus;
    _focusNode.addListener(_handleFocusChanged);
    if (!initial) {
      setState(() {});
    }
  }

  void _handleControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _handleFocusChanged() {
    if (!mounted) {
      return;
    }
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  void _teardownController() {
    _controller.removeListener(_handleControllerChanged);
    if (_ownsController) {
      _controller.dispose();
    }
  }

  void _teardownFocusNode() {
    _focusNode.removeListener(_handleFocusChanged);
    if (_ownsFocusNode) {
      _focusNode.dispose();
    }
  }

  @override
  void dispose() {
    _teardownController();
    _teardownFocusNode();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dsColors;
    final spacing = context.dsSpacing;
    final radius = BorderRadius.circular(context.dsRadii.md);
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final borderColor = hasError
        ? colors.danger
        : _isFocused
            ? colors.focus
            : colors.border;
    final fieldGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        widget.enabled
            ? Color.lerp(colors.surfaceContainer, Colors.white, 0.6) ??
                colors.surfaceContainer
            : colors.surfaceContainer.withOpacity(0.82),
        widget.enabled
            ? Color.lerp(
                  colors.surface,
                  colors.primary,
                  _isFocused ? 0.08 : 0.04,
                ) ??
                colors.surface
            : colors.surface.withOpacity(0.9),
      ],
    );

    final label = widget.label;
    final semanticsLabel = [
      if (label != null && label.isNotEmpty) label,
      if (hasError) 'Error: ${widget.errorText}',
    ].join('. ');

    return Semantics(
      container: true,
      textField: true,
      enabled: widget.enabled,
      label: semanticsLabel.isEmpty ? null : semanticsLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null && label.isNotEmpty) ...[
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: spacing.xs,
                vertical: spacing.xxs,
              ),
              decoration: BoxDecoration(
                color: (_isFocused ? colors.primary : colors.onSurface)
                    .withOpacity(_isFocused ? 0.1 : 0.05),
                borderRadius: BorderRadius.circular(context.dsRadii.pill),
              ),
              child: DsText(
                label,
                variant: DsTextVariant.label,
                color: _isFocused ? colors.primary : colors.onSurface,
                style: const TextStyle(
                  letterSpacing: 0.45,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            DsGap.v(spacing.xs),
          ],
          AnimatedContainer(
            duration: DsMotion.fast,
            curve: DsMotion.standardCurve,
            decoration: BoxDecoration(
              gradient: fieldGradient,
              borderRadius: radius,
              border: Border.all(
                color: borderColor.withOpacity(_isFocused ? 1 : 0.85),
                width: _isFocused ? 1.5 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: (_isFocused ? colors.primary : Colors.black)
                      .withOpacity(_isFocused ? 0.18 : 0.06),
                  blurRadius: _isFocused ? 28 : 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            padding: DsLayout.inputPadding(context),
            child: Row(
              crossAxisAlignment: widget.maxLines > 1
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                if (widget.leading != null) ...[
                  _AdornmentBubble(
                    color: colors.primary.withOpacity(0.12),
                    child: IconTheme(
                      data: IconThemeData(
                        color: colors.primary,
                        size: 18,
                      ),
                      child: widget.leading!,
                    ),
                  ),
                  DsGap.h(spacing.sm),
                ],
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    enabled: widget.enabled,
                    maxLines: widget.maxLines,
                    obscureText: widget.obscureText,
                    keyboardType: widget.keyboardType,
                    style: context.dsTypography.body.copyWith(
                      color: colors.onSurface,
                    ),
                    cursorColor: colors.primary,
                    maxLength: widget.maxLength,
                    buildCounter: (
                      BuildContext context, {
                      required int currentLength,
                      required bool isFocused,
                      required int? maxLength,
                    }) {
                      return null;
                    },
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: widget.hintText,
                      hintStyle: context.dsTypography.body.copyWith(
                        color: colors.onSurface.withOpacity(0.56),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {});
                      widget.onChanged?.call(value);
                    },
                  ),
                ),
                if (widget.trailing != null) ...[
                  DsGap.h(spacing.sm),
                  _AdornmentBubble(
                    color: (hasError ? colors.danger : colors.onSurface)
                        .withOpacity(0.1),
                    child: IconTheme(
                      data: IconThemeData(
                        color: hasError ? colors.danger : colors.onSurface,
                        size: 18,
                      ),
                      child: widget.trailing!,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (widget.helperText != null ||
              hasError ||
              (widget.showCounter && widget.maxLength != null)) ...[
            DsGap.v(spacing.xs),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: hasError
                      ? Semantics(
                          liveRegion: true,
                          child: _InfoBadge(
                            background: colors.danger.withOpacity(0.1),
                            foreground: colors.danger,
                            child: DsText(
                              widget.errorText!,
                              variant: DsTextVariant.label,
                              color: colors.danger,
                            ),
                          ),
                        )
                      : widget.helperText != null
                          ? _InfoBadge(
                              background: colors.onSurface.withOpacity(0.05),
                              foreground: colors.onSurface.withOpacity(0.72),
                              child: DsText(
                                widget.helperText!,
                                variant: DsTextVariant.label,
                                color: colors.onSurface.withOpacity(0.72),
                              ),
                            )
                          : const SizedBox.shrink(),
                ),
                if (widget.showCounter && widget.maxLength != null)
                  _InfoBadge(
                    background: colors.primary.withOpacity(0.08),
                    foreground: colors.onSurface.withOpacity(0.72),
                    child: DsText(
                      '${_controller.text.length}/${widget.maxLength}',
                      variant: DsTextVariant.label,
                      color: colors.onSurface.withOpacity(0.72),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _AdornmentBubble extends StatelessWidget {
  const _AdornmentBubble({
    required this.color,
    required this.child,
  });

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.95),
            color.withOpacity(0.68),
          ],
        ),
        borderRadius: BorderRadius.circular(context.dsRadii.sm),
      ),
      child: Center(child: child),
    );
  }
}

class _InfoBadge extends StatelessWidget {
  const _InfoBadge({
    required this.background,
    required this.foreground,
    required this.child,
  });

  final Color background;
  final Color foreground;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.dsSpacing.xs,
        vertical: context.dsSpacing.xxs,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(background, Colors.white, 0.18) ?? background,
            background,
          ],
        ),
        borderRadius: BorderRadius.circular(context.dsRadii.pill),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: foreground),
        child: child,
      ),
    );
  }
}
