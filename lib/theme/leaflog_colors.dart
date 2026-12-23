import 'package:material_ui/material_ui.dart';

/// Locked LeafLog palette tokens from DESIGN.md.
///
/// 60-30-10 balance:
/// - 60% Cream surface (`#F5F3EC`)
/// - 30% Deep Olive / Soft Sage structure (`#344E41` / `#9CAF88` / `#DAD7CD`)
/// - 10% Terracotta accent (`#C97B5C` — decorative / FAB highlight only)
abstract final class LeafColors {
  // Light theme locked tokens
  static const Color primary = Color(0xFF344E41); // Deep Olive
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFDAD7CD); // Sage Mist
  static const Color onPrimaryContainer = Color(0xFF344E41);

  static const Color secondary = Color(0xFF588157); // Garden Green (large/icons/charts only)
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFDDE6D5);
  static const Color onSecondaryContainer = Color(0xFF1F2A22);

  static const Color tertiary = Color(0xFFC97B5C); // Terracotta (decorative / FAB only)
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFF3DDD3);
  static const Color onTertiaryContainer = Color(0xFF4A2516);

  static const Color error = Color(0xFF9C4221); // Clay Red
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFF6DFD6);
  static const Color onErrorContainer = Color(0xFF5A220D);

  static const Color surface = Color(0xFFF5F3EC); // Cream
  static const Color surfaceContainer = Color(0xFFF5EFE0); // Warm Cream
  static const Color surfaceContainerHigh = Color(0xFFECE5D3);
  static const Color surfaceContainerLow = Color(0xFFF9F7F2);
  static const Color onSurface = Color(0xFF1F2A22); // Ink
  static const Color onSurfaceMuted = Color(0xFF515E55);

  static const Color sage = Color(0xFF9CAF88); // Soft Sage
  static const Color outline = Color(0xFFC8C5B8);
  static const Color outlineVariant = Color(0xFFE0DDD2);

  // Dark theme locked tokens
  static const Color darkSurface = Color(0xFF14201A);
  static const Color darkSurfaceContainer = Color(0xFF1F2A22);
  static const Color darkSurfaceContainerHigh = Color(0xFF28362C);
  static const Color darkSurfaceContainerLow = Color(0xFF19251E);
  static const Color darkPrimary = Color(0xFF9CAF88);
  static const Color darkOnPrimary = Color(0xFF14201A);
  static const Color darkPrimaryContainer = Color(0xFF2A3D31);
  static const Color darkOnPrimaryContainer = Color(0xFFE8EFE2);
  static const Color darkOnSurface = Color(0xFFF5F3EC);
  static const Color darkOnSurfaceMuted = Color(0xFFB5BEB4);
  static const Color darkOutline = Color(0xFF3E4D42);
  static const Color darkOutlineVariant = Color(0xFF2B382F);
  static const Color darkError = Color(0xFFE58C68);
  static const Color darkErrorContainer = Color(0xFF4F2414);
}
