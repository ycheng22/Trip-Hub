import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../data/remote/dto/external_dtos.dart';
import '../../providers/external_data_provider.dart';

/// Land polygons as [lng, lat] lists, loaded once from the bundled Natural Earth asset.
final Future<List<List<Offset>>> _worldPolygons = rootBundle
    .loadString('assets/maps/world_110m.json')
    .then((raw) => ((jsonDecode(raw) as Map<String, dynamic>)['polygons'] as List)
        .map((poly) => (poly as List)
            .map((p) => Offset(((p as List)[0] as num).toDouble(), (p[1] as num).toDouble()))
            .toList())
        .toList());

/// Static route map: trip airports on a cropped world outline. No map API, no key.
class RouteMap extends ConsumerWidget {
  final List<(String from, String to)> legs;
  static const double height = 160;

  const RouteMap({super.key, required this.legs});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final codes = {for (final l in legs) ...[l.$1, l.$2]}.toList()..sort();
    if (codes.isEmpty) return const SizedBox.shrink();
    final airportsAsync = ref.watch(airportsProvider(codes.join(',')));

    final skeleton = Container(
      height: height,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
    );

    return airportsAsync.when(
      loading: () => skeleton,
      error: (_, _) => const SizedBox.shrink(),
      data: (airports) {
        final byCode = {for (final a in airports) a.iata: a};
        final resolved = legs.where((l) => byCode.containsKey(l.$1) && byCode.containsKey(l.$2)).toList();
        if (resolved.isEmpty) return const SizedBox.shrink();
        return FutureBuilder<List<List<Offset>>>(
          future: _worldPolygons,
          builder: (context, snap) {
            if (!snap.hasData) return skeleton;
            return ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.card),
              child: SizedBox(
                height: height,
                width: double.infinity,
                child: CustomPaint(
                  painter: _RouteMapPainter(
                    polygons: snap.data!,
                    legs: [for (final l in resolved) (byCode[l.$1]!, byCode[l.$2]!)],
                    water: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
                    land: theme.colorScheme.surfaceContainerHighest,
                    coast: theme.colorScheme.outline,
                    route: theme.colorScheme.primary,
                    labelStyle: theme.textTheme.labelSmall!.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _RouteMapPainter extends CustomPainter {
  final List<List<Offset>> polygons;
  final List<(AirportDto, AirportDto)> legs;
  final Color water, land, coast, route;
  final TextStyle labelStyle;

  _RouteMapPainter({
    required this.polygons,
    required this.legs,
    required this.water,
    required this.land,
    required this.coast,
    required this.route,
    required this.labelStyle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final airports = {for (final l in legs) ...[l.$1, l.$2]}.toList();

    // Shift western longitudes by +360 when that makes the box narrower (trans-Pacific trips).
    final rawLngs = airports.map((a) => a.lng).toList();
    final shiftedLngs = rawLngs.map((l) => l < 0 ? l + 360 : l).toList();
    final rawSpan = rawLngs.reduce(math.max) - rawLngs.reduce(math.min);
    final shiftedSpan = shiftedLngs.reduce(math.max) - shiftedLngs.reduce(math.min);
    final shift = shiftedSpan < rawSpan;
    double lngOf(double lng) => shift && lng < 0 ? lng + 360 : lng;

    final lats = airports.map((a) => a.lat).toList();
    final lngs = airports.map((a) => lngOf(a.lng)).toList();
    final midLat = (lats.reduce(math.max) + lats.reduce(math.min)) / 2;
    final kx = math.cos(midLat * math.pi / 180).clamp(0.3, 1.0); // keep shapes plausible

    // Bounding box in "x-degrees" (lng * kx) and lat, padded 15%, min 20° x 12°.
    var minX = lngs.reduce(math.min) * kx, maxX = lngs.reduce(math.max) * kx;
    var minY = lats.reduce(math.min), maxY = lats.reduce(math.max);
    var spanX = math.max((maxX - minX) * 1.3, 20 * kx);
    var spanY = math.max((maxY - minY) * 1.3, 12.0);
    // Aspect-lock to the widget.
    final aspect = size.width / size.height;
    if (spanX / spanY < aspect) {
      spanX = spanY * aspect;
    } else {
      spanY = spanX / aspect;
    }
    final cx = (minX + maxX) / 2, cy = (minY + maxY) / 2;
    minX = cx - spanX / 2;
    maxY = cy + spanY / 2;

    Offset project(double lng, double lat) =>
        Offset((lng * kx - minX) / spanX * size.width, (maxY - lat) / spanY * size.height);

    canvas.drawRect(Offset.zero & size, Paint()..color = water);

    final landPaint = Paint()..color = land;
    final coastPaint = Paint()
      ..color = coast
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6;
    for (final offsetLng in shift ? const [0.0, 360.0] : const [0.0]) {
      for (final poly in polygons) {
        final path = Path();
        for (var i = 0; i < poly.length; i++) {
          final p = project(poly[i].dx + offsetLng, poly[i].dy);
          i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
        }
        path.close();
        canvas.drawPath(path, landPaint);
        canvas.drawPath(path, coastPaint);
      }
    }

    final routePaint = Paint()
      ..color = route
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final (from, to) in legs) {
      final a = project(lngOf(from.lng), from.lat);
      final b = project(lngOf(to.lng), to.lat);
      final mid = (a + b) / 2;
      final d = b - a;
      // Perpendicular offset of 20% of leg length; direction depends on travel direction,
      // so an outbound/return pair bows to opposite sides instead of overlapping.
      final normal = Offset(d.dy, -d.dx) * 0.2;
      final ctrl = mid + normal;
      canvas.drawPath(
        Path()
          ..moveTo(a.dx, a.dy)
          ..quadraticBezierTo(ctrl.dx, ctrl.dy, b.dx, b.dy),
        routePaint,
      );
    }

    final dotPaint = Paint()..color = route;
    for (final a in airports) {
      final p = project(lngOf(a.lng), a.lat);
      canvas.drawCircle(p, 4, dotPaint);
      final tp = TextPainter(text: TextSpan(text: a.iata, style: labelStyle), textDirection: TextDirection.ltr)
        ..layout();
      final dx = (p.dx + 6 + tp.width > size.width) ? p.dx - 6 - tp.width : p.dx + 6;
      tp.paint(canvas, Offset(dx, p.dy - tp.height - 2));
    }
  }

  @override
  bool shouldRepaint(covariant _RouteMapPainter old) => old.legs != legs || old.route != route;
}
