import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

enum SampleTicket {
  boardingPass('Boarding pass'),
  roundTrip('Round-trip itinerary');

  const SampleTicket(this.label);
  final String label;
}

const _size = Size(1200, 700);
const _navy = AppColors.deep;
const _grey = AppColors.muted;

/// Draws a fictional ticket as a PNG. Dates are always in the future, so a scan never looks stale.
Future<Uint8List> renderSampleTicket(SampleTicket kind, DateTime today) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(Offset.zero & _size, Paint()..color = Colors.white);
  canvas.drawRect(const Rect.fromLTWH(0, 0, 1200, 110), Paint()..color = _navy);

  void text(String s, double x, double y, double size, {Color color = Colors.black, bool bold = false}) {
    (TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: size,
          color: color,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout())
        .paint(canvas, Offset(x, y));
  }

  void field(String label, String value, double x, double y) {
    text(label, x, y, 22, color: _grey);
    text(value, x, y + 28, 36, bold: true);
  }

  final date = DateFormat('EEE, MMM d, yyyy');
  final out = date.format(today.add(const Duration(days: 20)));
  final back = date.format(today.add(const Duration(days: 24)));

  text('Blue Ridge Air', 40, 30, 44, color: Colors.white, bold: true);
  text('SAMPLE', 1000, 34, 38, color: Colors.white70, bold: true);

  switch (kind) {
    case SampleTicket.boardingPass:
      text('BOARDING PASS', 40, 135, 30, color: _navy, bold: true);
      text('CLT', 40, 185, 100, color: _navy, bold: true);
      text('Charlotte', 45, 300, 26, color: _grey);
      text('to', 330, 225, 36, color: _grey);
      text('DEN', 440, 185, 100, color: _navy, bold: true);
      text('Denver', 445, 300, 26, color: _grey);
      field('FLIGHT', 'Blue Ridge Air 2207', 760, 195);
      field('DATE', out, 40, 365);
      field('DEPARTS', '9:15 AM', 520, 365);
      field('ARRIVES', '10:55 AM', 800, 365);
      field('TERMINAL', 'A', 40, 480);
      field('GATE', 'A7', 260, 480);
      field('SEAT', '12F', 440, 480);
      field('GROUP', '3', 620, 480);
      field('CONFIRMATION', 'SAMP47', 800, 480);
      text('Times are local to each airport.', 40, 620, 24, color: _grey);
    case SampleTicket.roundTrip:
      text('YOUR ROUND-TRIP ITINERARY', 40, 135, 30, color: _navy, bold: true);
      text('Confirmation: SAMP48', 760, 137, 28, color: _grey);
      text('DEPARTURE', 40, 195, 26, color: _navy, bold: true);
      text('$out   ·   Blue Ridge Air 418', 40, 235, 32);
      text('CLT  8:30 AM   to   MIA  10:35 AM', 40, 285, 44, bold: true);
      text('Seat 9C   ·   Gate B4', 40, 345, 28, color: _grey);
      canvas.drawLine(
        const Offset(40, 405),
        const Offset(1160, 405),
        Paint()
          ..color = Colors.black12
          ..strokeWidth = 2,
      );
      text('RETURN', 40, 430, 26, color: _navy, bold: true);
      text('$back   ·   Blue Ridge Air 421', 40, 470, 32);
      text('MIA  6:20 PM   to   CLT  8:29 PM', 40, 520, 44, bold: true);
      text('Seat 10A   ·   Gate D22', 40, 580, 28, color: _grey);
      text('Times are local to each airport.', 40, 640, 24, color: _grey);
  }

  final image = await recorder.endRecording().toImage(_size.width.toInt(), _size.height.toInt());
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List();
}

/// Lets a demo visitor pick a sample ticket; null when dismissed.
Future<Uint8List?> pickSampleTicket(BuildContext context) async {
  final today = DateTime.now();
  final images = {
    for (final kind in SampleTicket.values) kind: await renderSampleTicket(kind, today),
  };
  if (!context.mounted) return null;
  return showModalBottomSheet<Uint8List>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Pick a sample ticket', style: Theme.of(ctx).textTheme.titleMedium),
            for (final MapEntry(key: kind, value: png) in images.entries) ...[
              const SizedBox(height: 16),
              Text(kind.label, style: Theme.of(ctx).textTheme.labelLarge),
              const SizedBox(height: 4),
              Semantics(
                button: true,
                label: 'Use sample: ${kind.label}',
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.row),
                  onTap: () => Navigator.pop(ctx, png),
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(maxHeight: 200),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.row)),
                      foregroundDecoration: BoxDecoration(
                        border: Border.all(color: Theme.of(ctx).colorScheme.outline),
                        borderRadius: BorderRadius.circular(AppRadius.row),
                      ),
                      child: AspectRatio(aspectRatio: _size.aspectRatio, child: Image.memory(png, fit: BoxFit.cover)),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
