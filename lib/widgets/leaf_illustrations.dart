import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/leaflog_colors.dart';

/// Botanical CustomPainter illustrations locked to LeafLog's exact palette.
enum LeafIllustrationKind {
  splashMark,
  onboardingCare,
  onboardingSchedule,
  onboardingStart,
  emptyGarden,
  allDone,
  noResults,
  emptyHistory,
  plantPlaceholder,
}

class LeafIllustration extends StatelessWidget {
  const LeafIllustration({
    super.key,
    required this.kind,
    this.size = 180,
    this.progress = 1.0,
  });

  final LeafIllustrationKind kind;
  final double size;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BotanicalPainter(
          kind: kind,
          isDark: isDark,
          progress: progress.clamp(0.0, 1.0),
        ),
      ),
    );
  }
}

class _BotanicalPainter extends CustomPainter {
  _BotanicalPainter({
    required this.kind,
    required this.isDark,
    required this.progress,
  });

  final LeafIllustrationKind kind;
  final bool isDark;
  final double progress;

  Color get _deep => isDark ? LeafColors.darkPrimary : LeafColors.primary;
  Color get _garden => LeafColors.secondary;
  Color get _sage => LeafColors.sage;
  Color get _mist =>
      isDark ? LeafColors.darkPrimaryContainer : LeafColors.primaryContainer;
  Color get _terracotta => LeafColors.tertiary;
  Color get _cream =>
      isDark ? LeafColors.darkSurfaceContainer : LeafColors.surfaceContainer;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    switch (kind) {
      case LeafIllustrationKind.splashMark:
        _paintSplashMark(canvas, w, h);
      case LeafIllustrationKind.onboardingCare:
        _paintOnboardingCare(canvas, w, h);
      case LeafIllustrationKind.onboardingSchedule:
        _paintOnboardingSchedule(canvas, w, h);
      case LeafIllustrationKind.onboardingStart:
        _paintEmptyGarden(canvas, w, h, warmBackdrop: true);
      case LeafIllustrationKind.emptyGarden:
        _paintEmptyGarden(canvas, w, h);
      case LeafIllustrationKind.allDone:
        _paintAllDone(canvas, w, h);
      case LeafIllustrationKind.noResults:
        _paintNoResults(canvas, w, h);
      case LeafIllustrationKind.emptyHistory:
        _paintEmptyHistory(canvas, w, h);
      case LeafIllustrationKind.plantPlaceholder:
        _paintPlantPlaceholder(canvas, w, h);
    }
  }

  void _paintBackdropBlob(Canvas canvas, double w, double h) {
    final blob = Paint()..color = _mist.withValues(alpha: isDark ? 0.55 : 0.65);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.54),
        width: w * 0.86,
        height: h * 0.78,
      ),
      blob,
    );
    final accentDot = Paint()..color = _terracotta.withValues(alpha: 0.25);
    canvas.drawCircle(Offset(w * 0.78, h * 0.24), w * 0.08, accentDot);
    final smallSage = Paint()..color = _sage.withValues(alpha: 0.35);
    canvas.drawCircle(Offset(w * 0.2, h * 0.3), w * 0.055, smallSage);
  }

  void _paintSplashMark(Canvas canvas, double w, double h) {
    final cx = w / 2;
    final cy = h / 2;
    final scale = 0.75 + 0.25 * progress;

    canvas.save();
    canvas.translate(cx, cy);
    canvas.scale(scale);
    canvas.translate(-cx, -cy);

    // Soft outer circle
    canvas.drawCircle(
      Offset(cx, cy),
      w * 0.44,
      Paint()..color = _mist.withValues(alpha: 0.7),
    );

    // Twin botanical leaves
    _drawLeaf(
      canvas,
      base: Offset(cx, h * 0.72),
      tip: Offset(cx - w * 0.24, h * 0.26),
      width: w * 0.22,
      fill: _garden,
      veinColor: _cream.withValues(alpha: 0.65),
    );
    _drawLeaf(
      canvas,
      base: Offset(cx, h * 0.74),
      tip: Offset(cx + w * 0.26, h * 0.30),
      width: w * 0.21,
      fill: _deep,
      veinColor: _sage.withValues(alpha: 0.75),
    );

    // Terracotta accent bud
    canvas.drawCircle(
      Offset(cx + w * 0.02, h * 0.28),
      w * 0.055,
      Paint()..color = _terracotta,
    );

    canvas.restore();
  }

  void _paintOnboardingCare(Canvas canvas, double w, double h) {
    _paintBackdropBlob(canvas, w, h);

    // Curved arch behind leaves
    final archPaint = Paint()
      ..color = _cream
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(w * 0.27, h * 0.16, w * 0.46, h * 0.66),
        topLeft: Radius.circular(w * 0.23),
        topRight: Radius.circular(w * 0.23),
        bottomLeft: Radius.circular(w * 0.06),
        bottomRight: Radius.circular(w * 0.06),
      ),
      archPaint,
    );

    // Leaves sprouting inside the arch
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.62),
      tip: Offset(w * 0.34, h * 0.30),
      width: w * 0.16,
      fill: _sage,
      veinColor: _deep.withValues(alpha: 0.35),
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.62),
      tip: Offset(w * 0.66, h * 0.28),
      width: w * 0.16,
      fill: _garden,
      veinColor: _cream.withValues(alpha: 0.55),
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.62),
      tip: Offset(w * 0.5, h * 0.22),
      width: w * 0.15,
      fill: _deep,
      veinColor: _sage.withValues(alpha: 0.65),
    );

    _drawPot(canvas, cx: w * 0.5, topY: h * 0.60, width: w * 0.28, height: h * 0.22);

    // Gentle sparkle dots
    final dot = Paint()..color = _terracotta;
    canvas.drawCircle(Offset(w * 0.23, h * 0.48), w * 0.025, dot);
    canvas.drawCircle(Offset(w * 0.77, h * 0.38), w * 0.03, dot);
  }

  void _paintOnboardingSchedule(Canvas canvas, double w, double h) {
    _paintBackdropBlob(canvas, w, h);

    // Minimalist calendar card
    final cardRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.20, h * 0.24, w * 0.60, h * 0.52),
      Radius.circular(w * 0.08),
    );
    canvas.drawRRect(cardRect, Paint()..color = _cream);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(w * 0.20, h * 0.24, w * 0.60, h * 0.14),
        topLeft: Radius.circular(w * 0.08),
        topRight: Radius.circular(w * 0.08),
      ),
      Paint()..color = _deep,
    );

    // Grid circles for schedule days
    for (var row = 0; row < 2; row++) {
      for (var col = 0; col < 3; col++) {
        final cx = w * (0.33 + col * 0.17);
        final cy = h * (0.50 + row * 0.14);
        final isCheck = (row == 0 && col == 1) || (row == 1 && col == 0);
        final isTerracotta = row == 1 && col == 2;
        final color = isCheck
            ? _garden
            : (isTerracotta ? _terracotta : _mist);
        canvas.drawCircle(Offset(cx, cy), w * 0.048, Paint()..color = color);
      }
    }

    // Water droplet floating top-right
    _drawDroplet(
      canvas,
      center: Offset(w * 0.76, h * 0.22),
      size: w * 0.14,
      color: _garden,
    );

    // Small sprouting leaf bottom-left
    _drawLeaf(
      canvas,
      base: Offset(w * 0.24, h * 0.78),
      tip: Offset(w * 0.12, h * 0.56),
      width: w * 0.11,
      fill: _sage,
      veinColor: _deep.withValues(alpha: 0.4),
    );
  }

  void _paintEmptyGarden(
    Canvas canvas,
    double w,
    double h, {
    bool warmBackdrop = false,
  }) {
    _paintBackdropBlob(canvas, w, h);

    if (warmBackdrop) {
      canvas.drawCircle(
        Offset(w * 0.5, h * 0.46),
        w * 0.28,
        Paint()..color = _cream.withValues(alpha: 0.9),
      );
    }

    // Subtle ground shelf line
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.79, w * 0.64, h * 0.035),
        Radius.circular(h * 0.02),
      ),
      Paint()..color = _deep.withValues(alpha: 0.18),
    );

    // Sprout stems
    _drawLeaf(
      canvas,
      base: Offset(w * 0.50, h * 0.55),
      tip: Offset(w * 0.30, h * 0.33),
      width: w * 0.17,
      fill: _sage,
      veinColor: _deep.withValues(alpha: 0.4),
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.50, h * 0.55),
      tip: Offset(w * 0.70, h * 0.30),
      width: w * 0.18,
      fill: _garden,
      veinColor: _cream.withValues(alpha: 0.55),
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.50, h * 0.55),
      tip: Offset(w * 0.50, h * 0.20),
      width: w * 0.15,
      fill: _deep,
      veinColor: _sage.withValues(alpha: 0.7),
    );

    _drawPot(canvas, cx: w * 0.50, topY: h * 0.54, width: w * 0.34, height: h * 0.25);

    // Small companion bud pot
    _drawPot(
      canvas,
      cx: w * 0.74,
      topY: h * 0.67,
      width: w * 0.14,
      height: h * 0.12,
      potColor: _sage,
      rimColor: _garden,
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.74, h * 0.67),
      tip: Offset(w * 0.79, h * 0.55),
      width: w * 0.08,
      fill: _garden,
      veinColor: _cream.withValues(alpha: 0.5),
    );
  }

  void _paintAllDone(Canvas canvas, double w, double h) {
    _paintBackdropBlob(canvas, w, h);

    final cx = w / 2;
    final cy = h / 2;

    // Wreath leaves around center circle
    for (var i = 0; i < 8; i++) {
      final angle = (i * math.pi / 4) - math.pi / 2;
      final base = Offset(
        cx + math.cos(angle) * w * 0.26,
        cy + math.sin(angle) * h * 0.26,
      );
      final tip = Offset(
        cx + math.cos(angle + 0.38) * w * 0.40,
        cy + math.sin(angle + 0.38) * h * 0.40,
      );
      _drawLeaf(
        canvas,
        base: base,
        tip: tip,
        width: w * 0.09,
        fill: i.isEven ? _garden : _sage,
        veinColor: _cream.withValues(alpha: 0.4),
      );
    }

    // Center badge
    canvas.drawCircle(Offset(cx, cy), w * 0.22, Paint()..color = _deep);

    // Crisp check stroke
    final check = Path()
      ..moveTo(cx - w * 0.09, cy + h * 0.005)
      ..lineTo(cx - w * 0.02, cy + h * 0.075)
      ..lineTo(cx + w * 0.10, cy - h * 0.065);
    canvas.drawPath(
      check,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.045
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(Offset(cx, cy - w * 0.34), w * 0.032, Paint()..color = _terracotta);
  }

  void _paintNoResults(Canvas canvas, double w, double h) {
    _paintBackdropBlob(canvas, w, h);

    final lensCenter = Offset(w * 0.46, h * 0.45);
    final radius = w * 0.22;

    // Handle
    canvas.drawLine(
      Offset(lensCenter.dx + radius * 0.72, lensCenter.dy + radius * 0.72),
      Offset(w * 0.78, h * 0.77),
      Paint()
        ..color = _deep
        ..strokeWidth = w * 0.065
        ..strokeCap = StrokeCap.round,
    );

    // Lens fill & ring
    canvas.drawCircle(lensCenter, radius, Paint()..color = _cream);
    canvas.drawCircle(
      lensCenter,
      radius,
      Paint()
        ..color = _deep
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.04,
    );

    // Tiny leaf inside lens
    _drawLeaf(
      canvas,
      base: Offset(lensCenter.dx - w * 0.06, lensCenter.dy + h * 0.08),
      tip: Offset(lensCenter.dx + w * 0.07, lensCenter.dy - h * 0.08),
      width: w * 0.11,
      fill: _sage,
      veinColor: _deep.withValues(alpha: 0.45),
    );
  }

  void _paintEmptyHistory(Canvas canvas, double w, double h) {
    _paintBackdropBlob(canvas, w, h);

    final heights = [0.22, 0.38, 0.30, 0.50, 0.36];
    final colors = [_mist, _sage, _mist, _garden, _sage];

    for (var i = 0; i < heights.length; i++) {
      final barW = w * 0.095;
      final x = w * 0.18 + i * w * 0.135;
      final barH = h * heights[i];
      final y = h * 0.76 - barH;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, barW, barH),
          Radius.circular(barW * 0.4),
        ),
        Paint()..color = colors[i],
      );
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.77, w * 0.72, h * 0.03),
        Radius.circular(h * 0.02),
      ),
      Paint()..color = _deep.withValues(alpha: 0.2),
    );

    _drawLeaf(
      canvas,
      base: Offset(w * 0.65, h * 0.26),
      tip: Offset(w * 0.79, h * 0.16),
      width: w * 0.10,
      fill: _deep,
      veinColor: _sage.withValues(alpha: 0.6),
    );
  }

  void _paintPlantPlaceholder(Canvas canvas, double w, double h) {
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = _mist);
    canvas.drawCircle(
      Offset(w * 0.8, h * 0.22),
      math.min(w, h) * 0.16,
      Paint()..color = _terracotta.withValues(alpha: 0.18),
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.78),
      tip: Offset(w * 0.30, h * 0.36),
      width: math.min(w, h) * 0.22,
      fill: _sage,
      veinColor: _deep.withValues(alpha: 0.35),
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.78),
      tip: Offset(w * 0.70, h * 0.32),
      width: math.min(w, h) * 0.24,
      fill: _garden,
      veinColor: _cream.withValues(alpha: 0.45),
    );
  }

  void _drawPot(
    Canvas canvas, {
    required double cx,
    required double topY,
    required double width,
    required double height,
    Color? potColor,
    Color? rimColor,
  }) {
    final pColor = potColor ?? _terracotta;
    final rColor = rimColor ?? Color.lerp(pColor, Colors.black, 0.1)!;

    final body = Path()
      ..moveTo(cx - width * 0.46, topY + height * 0.16)
      ..lineTo(cx + width * 0.46, topY + height * 0.16)
      ..lineTo(cx + width * 0.34, topY + height)
      ..quadraticBezierTo(
        cx,
        topY + height * 1.06,
        cx - width * 0.34,
        topY + height,
      )
      ..close();
    canvas.drawPath(body, Paint()..color = pColor);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - width * 0.52, topY, width * 1.04, height * 0.22),
        Radius.circular(height * 0.08),
      ),
      Paint()..color = rColor,
    );
  }

  void _drawDroplet(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color color,
  }) {
    final path = Path()
      ..moveTo(center.dx, center.dy - size * 0.6)
      ..quadraticBezierTo(
        center.dx + size * 0.52,
        center.dy + size * 0.05,
        center.dx,
        center.dy + size * 0.55,
      )
      ..quadraticBezierTo(
        center.dx - size * 0.52,
        center.dy + size * 0.05,
        center.dx,
        center.dy - size * 0.6,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _drawLeaf(
    Canvas canvas, {
    required Offset base,
    required Offset tip,
    required double width,
    required Color fill,
    required Color veinColor,
  }) {
    final dx = tip.dx - base.dx;
    final dy = tip.dy - base.dy;
    final len = math.sqrt(dx * dx + dy * dy);
    if (len < 1) return;

    final nx = -dy / len;
    final ny = dx / len;
    final mid = Offset((base.dx + tip.dx) / 2, (base.dy + tip.dy) / 2);

    final path = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(
        mid.dx + nx * width,
        mid.dy + ny * width,
        tip.dx,
        tip.dy,
      )
      ..quadraticBezierTo(
        mid.dx - nx * width,
        mid.dy - ny * width,
        base.dx,
        base.dy,
      )
      ..close();

    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawLine(
      base,
      Offset(base.dx + dx * 0.78, base.dy + dy * 0.78),
      Paint()
        ..color = veinColor
        ..strokeWidth = math.max(1.5, width * 0.09)
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _BotanicalPainter oldDelegate) {
    return oldDelegate.kind != kind ||
        oldDelegate.isDark != isDark ||
        oldDelegate.progress != progress;
  }
}
