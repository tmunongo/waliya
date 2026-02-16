import 'dart:ui' as ui;
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Generate Improved Icons and Splash', () async {
    // 1. Generate Main Icon
    await _generateIcon();

    // 2. Generate Splash Icon
    await _generateSplash();
  });
}

Future<void> _generateIcon() async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final size = 1024.0;

  // 1. Background
  final bgPaint = Paint()..color = const Color(0xFF0A0A0A);
  canvas.drawRect(Rect.fromLTWH(0, 0, size, size), bgPaint);

  // 2. Geometric Background Glow (Subtle radial)
  final center = Offset(size / 2, size / 2);
  final glowPaint = Paint()
    ..shader = ui.Gradient.radial(center, size * 0.6, [
      const Color(0xFF00FFB3).withOpacity(0.15), // Mint glow
      Colors.transparent,
    ]);
  canvas.drawRect(Rect.fromLTWH(0, 0, size, size), glowPaint);

  // Tower Definition
  final accentStart = const Color(0xFF00FFB3); // Bright Mint
  final accentEnd = const Color(0xFF00CFA0); // Slightly darker/richer Mint

  final centerX = size / 2;
  // Shift slightly up to center visually with shadow
  final baseY = size * 0.82;
  final blockWidthBase = size * 0.55;
  final blockHeight = size * 0.12;
  final spacing = size * 0.025; // Slightly larger spacing

  // Draw 5 blocks (bottom to top)
  for (int i = 0; i < 5; i++) {
    final y = baseY - (i * (blockHeight + spacing));
    // Non-linear tapering for more elegance (parabolic)
    final taperFactor = (i / 5.0);
    final width = blockWidthBase * (1.0 - (taperFactor * 0.5));
    final x = centerX - (width / 2);

    final rect = Rect.fromLTWH(x, y, width, blockHeight);
    final rrect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(16),
    ); // Softer corners

    // A. Drop Shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
    // Draw shadow slightly offset down
    canvas.drawRRect(rrect.shift(const Offset(0, 8)), shadowPaint);

    // B. Block Gradient Fill
    final gradientPaint = Paint()
      ..shader = ui.Gradient.linear(Offset(x, y), Offset(x, y + blockHeight), [
        accentStart,
        accentEnd,
      ]);
    canvas.drawRRect(rrect, gradientPaint);

    // C. "Glassy" Highlight (Top half overlay)
    final highlightPath = Path()..addRRect(rrect);
    // Clip to top half roughly
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(x, y, width, blockHeight * 0.4));
    canvas.drawRRect(rrect, Paint()..color = Colors.white.withOpacity(0.15));
    canvas.restore();

    // D. Inner Stroke (Inset)
    // We stroke nicely on top
    final strokePaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawRRect(rrect.deflate(3), strokePaint);
  }

  // Save
  await _saveImage(recorder, size, 'assets/icon/icon.png');

  // Generate foreground (same drawing but no background)
  await _generateForeground(size, accentStart, accentEnd);
}

Future<void> _generateForeground(
  double size,
  Color accentStart,
  Color accentEnd,
) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  // No Background or Glow for foreground layer usually, but let's transparent it

  final centerX = size / 2;
  final baseY = size * 0.82;
  final blockWidthBase = size * 0.55;
  final blockHeight = size * 0.12;
  final spacing = size * 0.025;

  for (int i = 0; i < 5; i++) {
    final y = baseY - (i * (blockHeight + spacing));
    final taperFactor = (i / 5.0);
    final width = blockWidthBase * (1.0 - (taperFactor * 0.5));
    final x = centerX - (width / 2);

    final rect = Rect.fromLTWH(x, y, width, blockHeight);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(16));

    // Shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
    canvas.drawRRect(rrect.shift(const Offset(0, 8)), shadowPaint);

    // Gradient
    final gradientPaint = Paint()
      ..shader = ui.Gradient.linear(Offset(x, y), Offset(x, y + blockHeight), [
        accentStart,
        accentEnd,
      ]);
    canvas.drawRRect(rrect, gradientPaint);

    // Highlight
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(x, y, width, blockHeight * 0.4));
    canvas.drawRRect(rrect, Paint()..color = Colors.white.withOpacity(0.15));
    canvas.restore();

    // Stroke
    final strokePaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawRRect(rrect.deflate(3), strokePaint);
  }

  await _saveImage(recorder, size, 'assets/icon/icon_foreground.png');
}

Future<void> _generateSplash() async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final size = 1024.0;

  // Splash is transparent (bg handled by native splash)
  // Just draw 3 clean gradient blocks, centered.

  final accentStart = const Color(0xFF00FFB3);
  final accentEnd = const Color(0xFF00CFA0);

  final centerX = size / 2;
  // Center vertically
  final centerY = size / 2;

  final blockWidthBase = size * 0.45;
  final blockHeight = size * 0.12;
  final spacing = size * 0.03;

  // Total height of 3 blocks + 2 spaces
  // y_start = centerY - (total_height / 2)
  final totalHeight = (3 * blockHeight) + (2 * spacing);
  final startY = centerY + (totalHeight / 2) - blockHeight; // Bottom block y

  for (int i = 0; i < 3; i++) {
    // i=0 bottom, i=1 middle, i=2 top
    final y = startY - (i * (blockHeight + spacing));

    final taperFactor = (i / 2.0); // 0 to 1
    final width =
        blockWidthBase * (1.0 - (taperFactor * 0.3)); // less taper for splash
    final x = centerX - (width / 2);

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(x, y, width, blockHeight),
      const Radius.circular(16),
    );

    // Gradient
    final gradientPaint = Paint()
      ..shader = ui.Gradient.linear(Offset(x, y), Offset(x, y + blockHeight), [
        accentStart,
        accentEnd,
      ]);
    canvas.drawRRect(rrect, gradientPaint);

    // Highlight
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(x, y, width, blockHeight * 0.4));
    canvas.drawRRect(rrect, Paint()..color = Colors.white.withOpacity(0.15));
    canvas.restore();

    // Stroke
    final strokePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawRRect(rrect.deflate(3), strokePaint);
  }

  await _saveImage(recorder, size, 'assets/icon/splash_icon.png');
}

Future<void> _saveImage(
  ui.PictureRecorder recorder,
  double size,
  String path,
) async {
  final picture = recorder.endRecording();
  final image = await picture.toImage(size.toInt(), size.toInt());
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  final buffer = byteData!.buffer.asUint8List();

  final file = File(path);
  if (!await file.parent.exists()) {
    await file.parent.create(recursive: true);
  }
  await file.writeAsBytes(buffer);
  print('Generated: ${file.path}');
}
