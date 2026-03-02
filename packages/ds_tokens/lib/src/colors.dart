import 'package:flutter/material.dart';

@immutable
class DsColors extends ThemeExtension<DsColors> {
  const DsColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.surface,
    required this.onSurface,
    required this.surfaceContainer,
    required this.border,
    required this.focus,
    required this.danger,
    required this.onDanger,
    required this.success,
    required this.onSuccess,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color surface;
  final Color onSurface;
  final Color surfaceContainer;
  final Color border;
  final Color focus;
  final Color danger;
  final Color onDanger;
  final Color success;
  final Color onSuccess;

  factory DsColors.light({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFF0F3DA8) : const Color(0xFF155EEF),
      onPrimary: Colors.white,
      primaryContainer:
          highContrast ? const Color(0xFFD7E5FF) : const Color(0xFFDFE9FF),
      onPrimaryContainer: const Color(0xFF0C245C),
      surface: highContrast ? const Color(0xFFF1F4FA) : const Color(0xFFF4F7FC),
      onSurface:
          highContrast ? const Color(0xFF101828) : const Color(0xFF172033),
      surfaceContainer:
          highContrast ? const Color(0xFFFFFFFF) : const Color(0xFFFCFDFE),
      border: highContrast ? const Color(0xFF334155) : const Color(0xFFD4DDED),
      focus: highContrast ? const Color(0xFF2155FF) : const Color(0xFF6A8BFF),
      danger: highContrast ? const Color(0xFFA61B1B) : const Color(0xFFD93F3F),
      onDanger: Colors.white,
      success: highContrast ? const Color(0xFF0E6C47) : const Color(0xFF138A63),
      onSuccess: Colors.white,
    );
  }

  factory DsColors.dark({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFFA8C2FF) : const Color(0xFF8BAEFF),
      onPrimary: const Color(0xFF07193D),
      primaryContainer:
          highContrast ? const Color(0xFF1C3777) : const Color(0xFF172B57),
      onPrimaryContainer: const Color(0xFFE7EEFF),
      surface: highContrast ? const Color(0xFF09111F) : const Color(0xFF0B1220),
      onSurface: const Color(0xFFE8EEFF),
      surfaceContainer:
          highContrast ? const Color(0xFF121A2D) : const Color(0xFF131C2E),
      border: highContrast ? const Color(0xFF8FA0BF) : const Color(0xFF2B3752),
      focus: const Color(0xFFB6C9FF),
      danger: highContrast ? const Color(0xFFFF9C94) : const Color(0xFFFF7D73),
      onDanger: const Color(0xFF2B0A07),
      success: highContrast ? const Color(0xFF74E4B0) : const Color(0xFF45D79B),
      onSuccess: const Color(0xFF082416),
    );
  }

  factory DsColors.brand({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFF7A2500) : const Color(0xFFBE4D0A),
      onPrimary: Colors.white,
      primaryContainer:
          highContrast ? const Color(0xFFFFE0CF) : const Color(0xFFFFE9DA),
      onPrimaryContainer: const Color(0xFF5E1D00),
      surface: highContrast ? const Color(0xFFFFF8F2) : const Color(0xFFFFFAF6),
      onSurface: const Color(0xFF2E2119),
      surfaceContainer:
          highContrast ? const Color(0xFFFFF0E4) : const Color(0xFFFFF3EA),
      border: highContrast ? const Color(0xFF7D573E) : const Color(0xFFE5C8B2),
      focus: highContrast ? const Color(0xFF8F3A00) : const Color(0xFFD56A21),
      danger: highContrast ? const Color(0xFFA61B1B) : const Color(0xFFD33E32),
      onDanger: Colors.white,
      success: highContrast ? const Color(0xFF146142) : const Color(0xFF1A8A59),
      onSuccess: Colors.white,
    );
  }

  @override
  DsColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? surface,
    Color? onSurface,
    Color? surfaceContainer,
    Color? border,
    Color? focus,
    Color? danger,
    Color? onDanger,
    Color? success,
    Color? onSuccess,
  }) {
    return DsColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      border: border ?? this.border,
      focus: focus ?? this.focus,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
    );
  }

  @override
  DsColors lerp(ThemeExtension<DsColors>? other, double t) {
    if (other is! DsColors) {
      return this;
    }

    return DsColors(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      primaryContainer:
          Color.lerp(primaryContainer, other.primaryContainer, t) ??
              primaryContainer,
      onPrimaryContainer:
          Color.lerp(onPrimaryContainer, other.onPrimaryContainer, t) ??
              onPrimaryContainer,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      onSurface: Color.lerp(onSurface, other.onSurface, t) ?? onSurface,
      surfaceContainer:
          Color.lerp(surfaceContainer, other.surfaceContainer, t) ??
              surfaceContainer,
      border: Color.lerp(border, other.border, t) ?? border,
      focus: Color.lerp(focus, other.focus, t) ?? focus,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
      onDanger: Color.lerp(onDanger, other.onDanger, t) ?? onDanger,
      success: Color.lerp(success, other.success, t) ?? success,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t) ?? onSuccess,
    );
  }
}
