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
      primary: highContrast ? const Color(0xFF003B88) : const Color(0xFF1E5EFF),
      onPrimary: Colors.white,
      primaryContainer:
          highContrast ? const Color(0xFFDCE8FF) : const Color(0xFFE8F0FF),
      onPrimaryContainer: const Color(0xFF0F1D40),
      surface: Colors.white,
      onSurface:
          highContrast ? const Color(0xFF111318) : const Color(0xFF1B1D22),
      surfaceContainer:
          highContrast ? const Color(0xFFF2F4F8) : const Color(0xFFF7F8FA),
      border: highContrast ? const Color(0xFF3A4354) : const Color(0xFFD5DAE3),
      focus: highContrast ? const Color(0xFF0A53FF) : const Color(0xFF4B7CFF),
      danger: highContrast ? const Color(0xFF9D1212) : const Color(0xFFD92D20),
      onDanger: Colors.white,
      success: highContrast ? const Color(0xFF0C6B33) : const Color(0xFF168A4A),
      onSuccess: Colors.white,
    );
  }

  factory DsColors.dark({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFF9DBBFF) : const Color(0xFF87A7FF),
      onPrimary: const Color(0xFF08204D),
      primaryContainer:
          highContrast ? const Color(0xFF173777) : const Color(0xFF1F3B73),
      onPrimaryContainer: const Color(0xFFE8F0FF),
      surface: highContrast ? const Color(0xFF090A0D) : const Color(0xFF111318),
      onSurface: const Color(0xFFF3F5F8),
      surfaceContainer:
          highContrast ? const Color(0xFF171A20) : const Color(0xFF1A1D24),
      border: highContrast ? const Color(0xFF96A0B4) : const Color(0xFF4C5568),
      focus: const Color(0xFFB9CBFF),
      danger: highContrast ? const Color(0xFFFF8A80) : const Color(0xFFFF6F61),
      onDanger: const Color(0xFF2B0A07),
      success: highContrast ? const Color(0xFF6BE39C) : const Color(0xFF4BCB7C),
      onSuccess: const Color(0xFF082E17),
    );
  }

  factory DsColors.brand({bool highContrast = false}) {
    return DsColors(
      primary: highContrast ? const Color(0xFF6F2C00) : const Color(0xFFB34700),
      onPrimary: Colors.white,
      primaryContainer:
          highContrast ? const Color(0xFFFFE6D7) : const Color(0xFFFFEFE5),
      onPrimaryContainer: const Color(0xFF4C1B00),
      surface: highContrast ? const Color(0xFFFFFAF5) : const Color(0xFFFFFCFA),
      onSurface: const Color(0xFF2A221B),
      surfaceContainer:
          highContrast ? const Color(0xFFFFF1E5) : const Color(0xFFFFF5EC),
      border: highContrast ? const Color(0xFF70533C) : const Color(0xFFE0C7B2),
      focus: highContrast ? const Color(0xFF8A3D09) : const Color(0xFFC35B17),
      danger: highContrast ? const Color(0xFF9D1212) : const Color(0xFFCF3227),
      onDanger: Colors.white,
      success: highContrast ? const Color(0xFF125F3B) : const Color(0xFF18794E),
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
