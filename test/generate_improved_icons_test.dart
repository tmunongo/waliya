import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Generate Minimal Amharic Icons and Splash', () async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Load physical fonts from Windows so we don't get the dummy test font squares (Ahem)
    await _loadSystemFont('Ebrima', r'C:\Windows\Fonts\ebrimabd.ttf');
    await _loadSystemFont('Segoe UI', r'C:\Windows\Fonts\segoeuib.ttf');

    // 1. Generate Main Icon
    await _generateIcon();

    // 2. Generate Splash Icon
    await _generateSplash();
  });
}

Future<void> _loadSystemFont(String family, String path) async {
  final file = File(path);
  if (!file.existsSync()) return;
  final bytes = await file.readAsBytes();
  final loader = FontLoader(family)
    ..addFont(Future.value(bytes.buffer.asByteData()));
  await loader.load();
}

Future<void> _generateIcon() async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final size = 1024.0;

  // 1. Background
  final bgPaint = Paint()..color = const Color(0xFF0A0A0A);
  canvas.drawRect(Rect.fromLTWH(0, 0, size, size), bgPaint);

  // 2. Background Glow
  final center = Offset(size / 2, size / 2);
  final glowPaint = Paint()
    ..shader = ui.Gradient.radial(center, size * 0.6, [
      const Color(0xFF00FFB3).withValues(alpha: 0.15),
      Colors.transparent,
    ]);
  canvas.drawRect(Rect.fromLTWH(0, 0, size, size), glowPaint);

  // 3. Draw Elements (Fidel + English Word)
  _drawIconContent(
    canvas,
    size,
    const Color(0xFF00FFB3),
    const Color(0xFFFFFFFF),
  );

  // Save Main Icon
  await _saveImage(recorder, size, 'assets/icon/icon.png');

  // Generate foreground (same foreground content but transparent background)
  await _generateForeground(
    size,
    const Color(0xFF00FFB3),
    const Color(0xFFFFFFFF),
  );
}

Future<void> _generateForeground(
  double size,
  Color accent,
  Color textColor,
) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  // No background, just content
  _drawIconContent(canvas, size, accent, textColor);

  await _saveImage(recorder, size, 'assets/icon/icon_foreground.png');
}

Future<void> _generateSplash() async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final size = 1024.0;

  // Transparent background for splash, just the content
  _drawIconContent(
    canvas,
    size,
    const Color(0xFF00FFB3),
    const Color(0xFFFFFFFF),
  );

  await _saveImage(recorder, size, 'assets/icon/splash_icon.png');
}

void _drawIconContent(
  Canvas canvas,
  double size,
  Color accentColor,
  Color textColor,
) {
  // Amharic Fidel 'ተ'
  final mainPainter = TextPainter(
    text: TextSpan(
      text: 'ተ',
      style: TextStyle(
        fontFamily: 'Ebrima',
        color: accentColor,
        fontSize: size * 0.55,
        fontWeight: FontWeight.bold,
      ),
    ),
    textDirection: TextDirection.ltr,
  );
  mainPainter.layout();
  mainPainter.paint(
    canvas,
    Offset(
      (size - mainPainter.width) / 2,
      (size - mainPainter.height) / 2 - (size * 0.08),
    ),
  );

  // English Word 'LEARN'
  final wordPainter = TextPainter(
    text: TextSpan(
      text: 'LEARN',
      style: TextStyle(
        fontFamily: 'Segoe UI',
        color: textColor,
        fontSize: size * 0.12,
        fontWeight: FontWeight.w900,
        letterSpacing: size * 0.03,
      ),
    ),
    textDirection: TextDirection.ltr,
  );
  wordPainter.layout();
  wordPainter.paint(
    canvas,
    Offset(
      (size - wordPainter.width) / 2,
      (size - mainPainter.height) / 2 + mainPainter.height - (size * 0.02),
    ),
  );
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
