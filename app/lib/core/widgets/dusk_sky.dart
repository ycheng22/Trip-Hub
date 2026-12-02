import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Where the dusk sky is shown: the trip page hero, a card in the trip list, or the login window.
enum SkyScene {
  hero(
    [Color(0xFF142C49), Color(0xFF1F4468), Color(0xFF46618E), Color(0xFF8E7A9B), Color(0xFFE0A38E)],
    [0, 0.40, 0.66, 0.86, 1],
  ),
  card(
    [Color(0xFF142C49), Color(0xFF1F4468), Color(0xFF46618E), Color(0xFF8E7A9B)],
    [0, 0.48, 0.82, 1],
  ),
  login(
    [Color(0xFF11263F), Color(0xFF183655), Color(0xFF2C5580), Color(0xFF50618F), Color(0xFF8E7A9B), Color(0xFFE0A38E)],
    [0, 0.26, 0.54, 0.74, 0.89, 1],
  );

  const SkyScene(this.colors, this.stops);

  final List<Color> colors;
  final List<double> stops;
}

/// The evening sky with clouds (and, on hero and card, the airplane) behind [child].
class DuskSky extends StatelessWidget {
  final SkyScene scene;

  /// Lower when text has to run across the airplane.
  final double planeOpacity;
  final Widget? child;

  const DuskSky({super.key, required this.scene, this.planeOpacity = 1, this.child});

  /// Left edge of the airplane on a hero of this width.
  static double heroPlaneLeft(double width) => width - 324 * _heroScale(width);

  static double _heroScale(double width) => width > 440 ? 0.6 : (width < 350 ? 0.4 : 0.5);

  @override
  Widget build(BuildContext context) => CustomPaint(painter: _SkyPainter(scene, planeOpacity), child: child);
}

/// The airplane alone, for the login page.
class DuskPlane extends StatelessWidget {
  final double scale;

  const DuskPlane({super.key, this.scale = 0.9});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: CustomPaint(size: Size(296 * scale, 132 * scale), painter: _PlanePainter(scale)),
      );
}

class _PlanePainter extends CustomPainter {
  final double scale;

  const _PlanePainter(this.scale);

  @override
  void paint(Canvas canvas, Size size) => _paintPlane(canvas, Offset(0, 8 * scale), scale, trail: 900);

  @override
  bool shouldRepaint(_PlanePainter old) => old.scale != scale;
}

class _SkyPainter extends CustomPainter {
  final SkyScene scene;
  final double planeOpacity;

  const _SkyPainter(this.scene, this.planeOpacity);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.save();
    canvas.clipRect(rect);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = ui.Gradient.linear(rect.topLeft, rect.bottomLeft, scene.colors, scene.stops),
    );
    final w = size.width, h = size.height;

    void cloud(double cx, double cy, double rx, double ry, Color color, double opacity) => canvas.drawOval(
          Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
          Paint()..color = color.withValues(alpha: opacity),
        );

    const peach = Color(0xFFF3B79B), rose = Color(0xFFC88A94), plum = Color(0xFFA9809F);
    switch (scene) {
      case SkyScene.hero:
        cloud(w * 0.84, h - 22, w * 0.42, 16, peach, 0.35);
        cloud(w * 0.20, h - 30, w * 0.34, 10, rose, 0.35);
        cloud(w * 0.70, h - 58, w * 0.25, 6, plum, 0.4);
        final s = DuskSky._heroScale(w);
        final fade = planeOpacity < 1;
        if (fade) canvas.saveLayer(rect, Paint()..color = Colors.white.withValues(alpha: planeOpacity));
        _paintPlane(canvas, Offset(DuskSky.heroPlaneLeft(w), w > 440 ? 30 : 68), s, trail: 260);
        if (fade) canvas.restore();
      case SkyScene.card:
        cloud(w * 0.81, h - 4, w * 0.34, 9, const Color(0xFFE0A38E), 0.45);
        _paintPlane(canvas, Offset(w - 144, h - 58), 0.4, trail: 208);
      case SkyScene.login:
        final star = Paint()..color = Colors.white.withValues(alpha: 0.6);
        for (final (x, y, r) in const [
          (0.13, 0.083, 1.2), (0.33, 0.045, 1.0), (0.55, 0.10, 1.3), (0.82, 0.054, 1.0),
          (0.91, 0.145, 1.2), (0.22, 0.163, 1.0), (0.68, 0.19, 1.0), (0.05, 0.22, 1.1),
        ]) {
          canvas.drawCircle(Offset(w * x, h * y), r, star);
        }
        cloud(w * 0.84, h * 0.947, w * 0.40, 26, peach, 0.4);
        cloud(w * 0.17, h * 0.915, w * 0.34, 18, rose, 0.4);
        cloud(w * 0.72, h * 0.863, w * 0.26, 11, plum, 0.4);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.scene != scene || old.planeOpacity != planeOpacity;
}

/// Side view of a small jet, about 290 x 110 before [scale]; [trail] is the length of the light streak.
void _paintPlane(Canvas canvas, Offset origin, double scale, {required double trail}) {
  canvas.save();
  canvas.translate(origin.dx, origin.dy);
  canvas.scale(scale);
  canvas.translate(150, 60);
  canvas.rotate(-11 * 3.141592653589793 / 180);
  canvas.translate(-150, -60);

  void fill(Path path, int color, [double opacity = 1]) =>
      canvas.drawPath(path, Paint()..color = Color(color).withValues(alpha: opacity));
  Path poly(List<double> p) {
    final path = Path()..moveTo(p[0], p[1]);
    for (var i = 2; i < p.length; i += 2) {
      path.lineTo(p[i], p[i + 1]);
    }
    return path..close();
  }

  canvas.drawPath(
    poly([-trail, 58, 18, 57, 18, 63]),
    Paint()
      ..shader = ui.Gradient.linear(
        Offset(-trail, 0),
        const Offset(18, 0),
        [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: 0.28)],
      ),
  );
  fill(poly([178, 47, 146, 20, 158, 19, 208, 46]), 0xFF5E7FB5); // far wing
  fill(poly([30, 57, 12, 16, 34, 16, 72, 47]), 0xFFF0A27C); // fin
  fill(
    Path()
      ..moveTo(20, 60)
      ..cubicTo(42, 50, 72, 45, 112, 44)
      ..lineTo(238, 43)
      ..cubicTo(262, 43, 280, 50, 290, 58)
      ..cubicTo(292, 60, 291, 63, 287, 65)
      ..cubicTo(275, 71, 258, 74, 238, 74)
      ..lineTo(122, 74)
      ..cubicTo(82, 74, 46, 69, 20, 60)
      ..close(),
    0xFFDDE8F7,
  ); // body
  fill(
    Path()
      ..moveTo(24, 61)
      ..cubicTo(60, 66, 90, 67, 122, 67)
      ..lineTo(250, 67)
      ..cubicTo(266, 67, 278, 66, 288, 64)
      ..cubicTo(276, 71, 258, 74, 238, 74)
      ..lineTo(122, 74)
      ..cubicTo(82, 74, 46, 69, 24, 61)
      ..close(),
    0xFF8FA9D0,
  ); // belly
  final window = Paint()..color = const Color(0xFF2B4272);
  for (var x = 104.0; x < 250; x += 9) {
    canvas.drawRect(Rect.fromLTWH(x, 55, 3, 4), window);
  }
  fill(poly([266, 51, 280, 56, 265, 57]), 0xFF2B4272); // cockpit
  fill(poly([42, 59, 12, 72, 26, 74, 70, 63]), 0xFF7C98C4); // tailplane
  canvas.drawRRect(
    RRect.fromRectAndRadius(const Rect.fromLTWH(138, 80, 34, 14), const Radius.circular(7)),
    Paint()..color = const Color(0xFF4F6EA3),
  ); // engine
  fill(poly([172, 62, 100, 104, 118, 106, 212, 66]), 0xFFA9BEDF); // near wing
  canvas.restore();
}
