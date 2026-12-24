import 'package:material_ui/material_ui.dart';

/// Phosphor icon weight styles supported by LeafLog's bundled MIT TTFs.
enum PhosphorIconsStyle {
  thin,
  light,
  regular,
  bold,
  fill,
  duotone,
}

/// Flutter 3.50-compatible Phosphor icon descriptor that composes `IconData`
/// instead of extending the now-`final` `IconData` class.
class PhosphorIconData {
  const PhosphorIconData(this.primary, {this.secondary});

  final IconData primary;
  final IconData? secondary;

  bool get isDuotone => secondary != null;
}

/// Renders a Phosphor icon (including true two-layer duotone icons) using the
/// bundled MIT-licensed Phosphor TTF fonts.
class PhosphorIcon extends StatelessWidget {
  const PhosphorIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.duotoneSecondaryColor,
    this.duotoneSecondaryOpacity = 0.25,
    this.semanticLabel,
  });

  final PhosphorIconData icon;
  final double? size;
  final Color? color;
  final Color? duotoneSecondaryColor;
  final double duotoneSecondaryOpacity;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 24.0;
    final resolvedColor = color ?? iconTheme.color;

    if (!icon.isDuotone) {
      return Icon(
        icon.primary,
        size: resolvedSize,
        color: resolvedColor,
        semanticLabel: semanticLabel,
      );
    }

    final secondaryBase = duotoneSecondaryColor ?? resolvedColor;
    final secondaryColor = secondaryBase?.withValues(
      alpha: duotoneSecondaryOpacity,
    );

    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: resolvedSize,
          height: resolvedSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                icon.secondary!,
                size: resolvedSize,
                color: secondaryColor,
              ),
              Icon(
                icon.primary,
                size: resolvedSize,
                color: resolvedColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Regular-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsRegular {
  static const _family = 'PhosphorRegular';

  static const archive = PhosphorIconData(IconData(0xe00c, fontFamily: _family));
  static const arrowCounterClockwise = PhosphorIconData(IconData(0xe038, fontFamily: _family));
  static const arrowLeft = PhosphorIconData(IconData(0xe058, fontFamily: _family));
  static const arrowRight = PhosphorIconData(IconData(0xe06c, fontFamily: _family));
  static const calendarBlank = PhosphorIconData(IconData(0xe10a, fontFamily: _family));
  static const calendarCheck = PhosphorIconData(IconData(0xe712, fontFamily: _family));
  static const camera = PhosphorIconData(IconData(0xe10e, fontFamily: _family));
  static const caretRight = PhosphorIconData(IconData(0xe13a, fontFamily: _family));
  static const chartBar = PhosphorIconData(IconData(0xe150, fontFamily: _family));
  static const check = PhosphorIconData(IconData(0xe182, fontFamily: _family));
  static const clock = PhosphorIconData(IconData(0xe19a, fontFamily: _family));
  static const cloudSun = PhosphorIconData(IconData(0xe540, fontFamily: _family));
  static const dotsThreeVertical = PhosphorIconData(IconData(0xe208, fontFamily: _family));
  static const downloadSimple = PhosphorIconData(IconData(0xe20c, fontFamily: _family));
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const export = PhosphorIconData(IconData(0xeaf0, fontFamily: _family));
  static const fileText = PhosphorIconData(IconData(0xe23a, fontFamily: _family));
  static const flask = PhosphorIconData(IconData(0xe79e, fontFamily: _family));
  static const gear = PhosphorIconData(IconData(0xe270, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const houseLine = PhosphorIconData(IconData(0xe2c4, fontFamily: _family));
  static const image = PhosphorIconData(IconData(0xe2ca, fontFamily: _family));
  static const info = PhosphorIconData(IconData(0xe2ce, fontFamily: _family));
  static const leaf = PhosphorIconData(IconData(0xe2da, fontFamily: _family));
  static const list = PhosphorIconData(IconData(0xe2f0, fontFamily: _family));
  static const magnifyingGlass = PhosphorIconData(IconData(0xe30c, fontFamily: _family));
  static const minus = PhosphorIconData(IconData(0xe32a, fontFamily: _family));
  static const moon = PhosphorIconData(IconData(0xe330, fontFamily: _family));
  static const pencilSimple = PhosphorIconData(IconData(0xe3b4, fontFamily: _family));
  static const plant = PhosphorIconData(IconData(0xebae, fontFamily: _family));
  static const plus = PhosphorIconData(IconData(0xe3d4, fontFamily: _family));
  static const pottedPlant = PhosphorIconData(IconData(0xec22, fontFamily: _family));
  static const scissors = PhosphorIconData(IconData(0xeae0, fontFamily: _family));
  static const skipForward = PhosphorIconData(IconData(0xe5a6, fontFamily: _family));
  static const slidersHorizontal = PhosphorIconData(IconData(0xe434, fontFamily: _family));
  static const sparkle = PhosphorIconData(IconData(0xe6a2, fontFamily: _family));
  static const sprayBottle = PhosphorIconData(IconData(0xe7e4, fontFamily: _family));
  static const squaresFour = PhosphorIconData(IconData(0xe464, fontFamily: _family));
  static const sun = PhosphorIconData(IconData(0xe472, fontFamily: _family));
  static const sunHorizon = PhosphorIconData(IconData(0xe5b6, fontFamily: _family));
  static const trash = PhosphorIconData(IconData(0xe4a6, fontFamily: _family));
  static const user = PhosphorIconData(IconData(0xe4c2, fontFamily: _family));
  static const x = PhosphorIconData(IconData(0xe4f6, fontFamily: _family));
}

/// Fill-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsFill {
  static const _family = 'PhosphorFill';

  static const calendarCheck = PhosphorIconData(IconData(0xe712, fontFamily: _family));
  static const checkCircle = PhosphorIconData(IconData(0xe184, fontFamily: _family));
  static const cloudSun = PhosphorIconData(IconData(0xe540, fontFamily: _family));
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const flask = PhosphorIconData(IconData(0xe79e, fontFamily: _family));
  static const house = PhosphorIconData(IconData(0xe2c2, fontFamily: _family));
  static const moon = PhosphorIconData(IconData(0xe330, fontFamily: _family));
  static const plant = PhosphorIconData(IconData(0xebae, fontFamily: _family));
  static const pottedPlant = PhosphorIconData(IconData(0xec22, fontFamily: _family));
  static const scissors = PhosphorIconData(IconData(0xeae0, fontFamily: _family));
  static const sprayBottle = PhosphorIconData(IconData(0xe7e4, fontFamily: _family));
  static const sun = PhosphorIconData(IconData(0xe472, fontFamily: _family));
  static const sunHorizon = PhosphorIconData(IconData(0xe5b6, fontFamily: _family));
  static const user = PhosphorIconData(IconData(0xe4c2, fontFamily: _family));
  static const warningCircle = PhosphorIconData(IconData(0xe4e2, fontFamily: _family));
}

/// Bold-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsBold {
  static const _family = 'PhosphorBold';

  static const check = PhosphorIconData(IconData(0xe182, fontFamily: _family));
  static const checkCircle = PhosphorIconData(IconData(0xe184, fontFamily: _family));
  static const drop = PhosphorIconData(IconData(0xe210, fontFamily: _family));
  static const flask = PhosphorIconData(IconData(0xe79e, fontFamily: _family));
  static const plus = PhosphorIconData(IconData(0xe3d4, fontFamily: _family));
  static const pottedPlant = PhosphorIconData(IconData(0xec22, fontFamily: _family));
  static const scissors = PhosphorIconData(IconData(0xeae0, fontFamily: _family));
  static const sprayBottle = PhosphorIconData(IconData(0xe7e4, fontFamily: _family));
}

/// Duotone-weight Phosphor icons (MIT License).
abstract final class PhosphorIconsDuotone {
  static const _family = 'PhosphorDuotone';

  static const bell = PhosphorIconData(
    IconData(0xe0ce, fontFamily: _family),
    secondary: IconData(0xe0cf, fontFamily: _family),
  );
  static const bellSlash = PhosphorIconData(
    IconData(0xe0d4, fontFamily: _family),
    secondary: IconData(0xe0d5, fontFamily: _family),
  );
  static const calendarCheck = PhosphorIconData(
    IconData(0xe712, fontFamily: _family),
    secondary: IconData(0xe713, fontFamily: _family),
  );
  static const chartBar = PhosphorIconData(
    IconData(0xe150, fontFamily: _family),
    secondary: IconData(0xe151, fontFamily: _family),
  );
  static const cloudRain = PhosphorIconData(
    IconData(0xe1b4, fontFamily: _family),
    secondary: IconData(0xe1b5, fontFamily: _family),
  );
  static const cloudSun = PhosphorIconData(
    IconData(0xe540, fontFamily: _family),
    secondary: IconData(0xe541, fontFamily: _family),
  );
  static const drop = PhosphorIconData(
    IconData(0xe210, fontFamily: _family),
    secondary: IconData(0xe211, fontFamily: _family),
  );
  static const fire = PhosphorIconData(
    IconData(0xe242, fontFamily: _family),
    secondary: IconData(0xe243, fontFamily: _family),
  );
  static const flask = PhosphorIconData(
    IconData(0xe79e, fontFamily: _family),
    secondary: IconData(0xe79f, fontFamily: _family),
  );
  static const info = PhosphorIconData(
    IconData(0xe2ce, fontFamily: _family),
    secondary: IconData(0xe2cf, fontFamily: _family),
  );
  static const leaf = PhosphorIconData(
    IconData(0xe2da, fontFamily: _family),
    secondary: IconData(0xe2db, fontFamily: _family),
  );
  static const moon = PhosphorIconData(
    IconData(0xe330, fontFamily: _family),
    secondary: IconData(0xe331, fontFamily: _family),
  );
  static const plant = PhosphorIconData(
    IconData(0xebae, fontFamily: _family),
    secondary: IconData(0xebaf, fontFamily: _family),
  );
  static const pottedPlant = PhosphorIconData(
    IconData(0xec22, fontFamily: _family),
    secondary: IconData(0xec23, fontFamily: _family),
  );
  static const ruler = PhosphorIconData(
    IconData(0xe6b8, fontFamily: _family),
    secondary: IconData(0xe6b9, fontFamily: _family),
  );
  static const scissors = PhosphorIconData(
    IconData(0xeae0, fontFamily: _family),
    secondary: IconData(0xeae1, fontFamily: _family),
  );
  static const sparkle = PhosphorIconData(
    IconData(0xe6a2, fontFamily: _family),
    secondary: IconData(0xe6a3, fontFamily: _family),
  );
  static const sprayBottle = PhosphorIconData(
    IconData(0xe7e4, fontFamily: _family),
    secondary: IconData(0xe7e8, fontFamily: _family),
  );
  static const sun = PhosphorIconData(
    IconData(0xe472, fontFamily: _family),
    secondary: IconData(0xe473, fontFamily: _family),
  );
  static const sunHorizon = PhosphorIconData(
    IconData(0xe5b6, fontFamily: _family),
    secondary: IconData(0xe5b7, fontFamily: _family),
  );
  static const thermometer = PhosphorIconData(
    IconData(0xe5c6, fontFamily: _family),
    secondary: IconData(0xe5c7, fontFamily: _family),
  );
}
