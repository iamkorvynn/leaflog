import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'leaf_illustrations.dart';

/// Displays a plant's local photo when available, or a calm botanical
/// placeholder without ever throwing on missing/deleted files.
class PlantPhoto extends StatelessWidget {
  const PlantPhoto({
    super.key,
    this.photoPath,
    this.fit = BoxFit.cover,
    this.heroTag,
    this.borderRadius,
  });

  final String? photoPath;
  final BoxFit fit;
  final Object? heroTag;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    Widget content;
    final path = photoPath?.trim();
    if (path != null && path.isNotEmpty) {
      final file = File(path);
      if (file.existsSync()) {
        content = Image.file(
          file,
          fit: fit,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (_, _, _) => const _PlaceholderFill(),
        );
      } else {
        content = const _PlaceholderFill();
      }
    } else {
      content = const _PlaceholderFill();
    }

    if (borderRadius != null) {
      content = ClipRRect(borderRadius: borderRadius!, child: content);
    }

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: content);
    }
    return content;
  }
}

class _PlaceholderFill extends StatelessWidget {
  const _PlaceholderFill();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest.shortestSide;
        return FittedBox(
          fit: BoxFit.cover,
          child: LeafIllustration(
            kind: LeafIllustrationKind.plantPlaceholder,
            size: size.isFinite && size > 0 ? size : 120,
          ),
        );
      },
    );
  }
}
