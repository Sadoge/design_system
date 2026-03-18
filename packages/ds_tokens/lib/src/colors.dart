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
      primary: highContrast ? const Color(0xFF0B5C55) : const Color(0xFF0F766E),
      onPrimary: Colors.white,
      primaryContainer:
          highContrast ? const Color(0xFFC5F5ED) : const Color(0xFFD8FBF4),
      onPrimaryContainer: const Color(0xFF083C36),
      surface: highContrast ? const Color(0xFFF1F6F5) : const Color(0xFFF6F8F7),
      onSurface:
          highContrast ? const Color(0xFF112524) : const Color(0xFF18302E),
      surfaceContainer:
          highContrast ? const Color(0xFFFFFFFF) : const Color(0xFFFDFEFD),
      border: highContrast ? const Color(0xFF35504D) : const Color(0xFFD6E4E1),
      focus: highContrast ? const Color(0xFF0A8B80) : const Color(0xFF1BA99A),
      danger: highContrast ? const Color(0xFF9B2730) : const Color(0xFFDC4C63),
      onDanger: Colors.white,
      success: highContrast ? const Color(0xFF0D7352) : const Color(0xFF14946A),
      onSuccess: Colors.white,
    );
  }

  factory DsColors.dark({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFF8EF1E1) : const Color(0xFF67E6D3),
      onPrimary: const Color(0xFF032B27),
      primaryContainer:
          highContrast ? const Color(0xFF124C46) : const Color(0xFF0F3E3A),
      onPrimaryContainer: const Color(0xFFD5FBF4),
      surface: highContrast ? const Color(0xFF071715) : const Color(0xFF0A1414),
      onSurface: const Color(0xFFE7F5F3),
      surfaceContainer:
          highContrast ? const Color(0xFF0F2321) : const Color(0xFF102220),
      border: highContrast ? const Color(0xFF6E9B95) : const Color(0xFF23423F),
      focus: const Color(0xFF7CEFE0),
      danger: highContrast ? const Color(0xFFFFA9B2) : const Color(0xFFFF8A9A),
      onDanger: const Color(0xFF350811),
      success: highContrast ? const Color(0xFF5EF5BE) : const Color(0xFF39E3A6),
      onSuccess: const Color(0xFF062218),
    );
  }

  factory DsColors.brand({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFF9A2A40) : const Color(0xFFEF476F),
      onPrimary: Colors.white,
      primaryContainer:
          highContrast ? const Color(0xFFFFD6E1) : const Color(0xFFFFE2EA),
      onPrimaryContainer: const Color(0xFF5F1024),
      surface: highContrast ? const Color(0xFFFFF7F9) : const Color(0xFFFFF8FB),
      onSurface: const Color(0xFF311A22),
      surfaceContainer:
          highContrast ? const Color(0xFFFFEEF3) : const Color(0xFFFFF0F5),
      border: highContrast ? const Color(0xFF7C4A59) : const Color(0xFFEBCED8),
      focus: highContrast ? const Color(0xFFB72F53) : const Color(0xFFFF5C84),
      danger: highContrast ? const Color(0xFFB02237) : const Color(0xFFE83E5C),
      onDanger: Colors.white,
      success: highContrast ? const Color(0xFF0F6A55) : const Color(0xFF119D85),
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
