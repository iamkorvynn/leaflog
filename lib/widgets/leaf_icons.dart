import 'package:material_ui/material_ui.dart';
import 'phosphor_shim.dart';

import '../domain/models/care_action.dart';
import '../domain/models/light_level.dart';
import '../theme/leaflog_colors.dart';

/// Centralized Phosphor icon helpers so LeafLog uses Phosphor icons exclusively.
abstract final class LeafIcons {
  static PhosphorIconData forCareAction(
    CareActionType action, {
    PhosphorIconsStyle style = PhosphorIconsStyle.regular,
  }) {
    switch (action) {
      case CareActionType.water:
        return _water(style);
      case CareActionType.fertilize:
        return _fertilize(style);
      case CareActionType.mist:
        return _mist(style);
      case CareActionType.prune:
        return _prune(style);
      case CareActionType.repot:
        return _repot(style);
    }
  }

  static PhosphorIconData forLightLevel(
    LightLevel level, {
    PhosphorIconsStyle style = PhosphorIconsStyle.regular,
  }) {
    switch (level) {
      case LightLevel.low:
        return style == PhosphorIconsStyle.duotone
            ? PhosphorIconsDuotone.moon
            : (style == PhosphorIconsStyle.fill
                ? PhosphorIconsFill.moon
                : PhosphorIconsRegular.moon);
      case LightLevel.medium:
        return style == PhosphorIconsStyle.duotone
            ? PhosphorIconsDuotone.cloudSun
            : (style == PhosphorIconsStyle.fill
                ? PhosphorIconsFill.cloudSun
                : PhosphorIconsRegular.cloudSun);
      case LightLevel.brightIndirect:
        return style == PhosphorIconsStyle.duotone
            ? PhosphorIconsDuotone.sun
            : (style == PhosphorIconsStyle.fill
                ? PhosphorIconsFill.sun
                : PhosphorIconsRegular.sun);
      case LightLevel.direct:
        return style == PhosphorIconsStyle.duotone
            ? PhosphorIconsDuotone.sunHorizon
            : (style == PhosphorIconsStyle.fill
                ? PhosphorIconsFill.sunHorizon
                : PhosphorIconsRegular.sunHorizon);
    }
  }

  static Color tintForCareAction(CareActionType action, ColorScheme scheme) {
    switch (action) {
      case CareActionType.water:
        return LeafColors.secondary;
      case CareActionType.fertilize:
        return scheme.primary;
      case CareActionType.mist:
        return LeafColors.sage;
      case CareActionType.prune:
        return LeafColors.tertiary;
      case CareActionType.repot:
        return LeafColors.tertiary;
    }
  }

  /// Renders a duotone Phosphor icon styled in Deep Olive + Soft Sage.
  static Widget duotone(
    PhosphorIconData icon, {
    double size = 24,
    Color? primaryColor,
    Color? secondaryColor,
  }) {
    return PhosphorIcon(
      icon,
      size: size,
      color: primaryColor ?? LeafColors.primary,
      duotoneSecondaryColor: secondaryColor ?? LeafColors.sage,
      duotoneSecondaryOpacity: 0.45,
    );
  }

  static PhosphorIconData _water(PhosphorIconsStyle style) {
    switch (style) {
      case PhosphorIconsStyle.fill:
        return PhosphorIconsFill.drop;
      case PhosphorIconsStyle.duotone:
        return PhosphorIconsDuotone.drop;
      case PhosphorIconsStyle.bold:
        return PhosphorIconsBold.drop;
      case PhosphorIconsStyle.light:
      case PhosphorIconsStyle.thin:
      case PhosphorIconsStyle.regular:
        return PhosphorIconsRegular.drop;
    }
  }

  static PhosphorIconData _fertilize(PhosphorIconsStyle style) {
    switch (style) {
      case PhosphorIconsStyle.fill:
        return PhosphorIconsFill.flask;
      case PhosphorIconsStyle.duotone:
        return PhosphorIconsDuotone.flask;
      case PhosphorIconsStyle.bold:
        return PhosphorIconsBold.flask;
      case PhosphorIconsStyle.light:
      case PhosphorIconsStyle.thin:
      case PhosphorIconsStyle.regular:
        return PhosphorIconsRegular.flask;
    }
  }

  static PhosphorIconData _mist(PhosphorIconsStyle style) {
    switch (style) {
      case PhosphorIconsStyle.fill:
        return PhosphorIconsFill.sprayBottle;
      case PhosphorIconsStyle.duotone:
        return PhosphorIconsDuotone.sprayBottle;
      case PhosphorIconsStyle.bold:
        return PhosphorIconsBold.sprayBottle;
      case PhosphorIconsStyle.light:
      case PhosphorIconsStyle.thin:
      case PhosphorIconsStyle.regular:
        return PhosphorIconsRegular.sprayBottle;
    }
  }

  static PhosphorIconData _prune(PhosphorIconsStyle style) {
    switch (style) {
      case PhosphorIconsStyle.fill:
        return PhosphorIconsFill.scissors;
      case PhosphorIconsStyle.duotone:
        return PhosphorIconsDuotone.scissors;
      case PhosphorIconsStyle.bold:
        return PhosphorIconsBold.scissors;
      case PhosphorIconsStyle.light:
      case PhosphorIconsStyle.thin:
      case PhosphorIconsStyle.regular:
        return PhosphorIconsRegular.scissors;
    }
  }

  static PhosphorIconData _repot(PhosphorIconsStyle style) {
    switch (style) {
      case PhosphorIconsStyle.fill:
        return PhosphorIconsFill.pottedPlant;
      case PhosphorIconsStyle.duotone:
        return PhosphorIconsDuotone.pottedPlant;
      case PhosphorIconsStyle.bold:
        return PhosphorIconsBold.pottedPlant;
      case PhosphorIconsStyle.light:
      case PhosphorIconsStyle.thin:
      case PhosphorIconsStyle.regular:
        return PhosphorIconsRegular.pottedPlant;
    }
  }
}
