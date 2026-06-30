import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';
import '../game.dart';

class BackgroundComponent extends Component with HasGameReference<FloodGame> {
  final List<_Building> _buildings = [];
  final List<_Cloud> _clouds = [];
  BackgroundComponent() {
    _generateBuildings();
    _generateClouds();
  }

  void _generateBuildings() {
    for (double x = 0; x < 1200; x += 60 + (x % 40)) {
      final height = 60.0 + (x * 7) % 200;
      final w = 40 + (x * 5) % 60;
      final colorValue = 80 + ((x * 3) % 40).toInt();
      _buildings.add(_Building(
        x: x,
        width: w,
        height: height,
        color: Color.fromARGB(255, colorValue, colorValue, colorValue + 10),
      ));
    }
  }

  void _generateClouds() {
    final rng = Random(42);
    for (int i = 0; i < 5; i++) {
      _clouds.add(_Cloud(
        x: rng.nextDouble() * 500,
        y: 30 + rng.nextDouble() * 150,
        width: 40 + rng.nextDouble() * 60,
        speed: 5 + rng.nextDouble() * 10,
        alpha: 60 + rng.nextDouble() * 80,
      ));
    }
  }

  @override
  void update(double dt) {
    final speed = game.difficultySystem.currentSpeed * 0.3;

    for (final b in _buildings) {
      b.x -= speed * dt;
      if (b.x + b.width < 0) {
        b.x += 1200;
      }
    }

    for (final c in _clouds) {
      c.x -= c.speed * dt;
      if (c.x + c.width < 0) {
        c.x += 400 + c.width;
        c.y = 30 + (c.y * 7) % 150;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    // Sky gradient
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: const Alignment(0, -1),
        end: const Alignment(0, 1),
        colors: const [
          Color(0xFF4A90D9),
          Color(0xFF87CEEB),
          Color(0xFFB8E6B8),
        ],
      ).createShader(Rect.fromLTWH(0, 0, 400, 620));
    canvas.drawRect(Rect.fromLTWH(0, 0, 400, 620), skyPaint);

    // Sun
    final sunPaint = Paint()..color = const Color(0x80FFF9C4);
    canvas.drawCircle(const Offset(340, 50), 30, sunPaint);
    final sunCorePaint = Paint()..color = const Color(0xB0FFF176);
    canvas.drawCircle(const Offset(340, 50), 18, sunCorePaint);

    // Clouds
    for (final c in _clouds) {
      final cloudPaint = Paint()
        ..color = Color.fromRGBO(1, 1, 1, c.alpha / 255.0);
      canvas.drawCircle(Offset(c.x, c.y), c.width * 0.3, cloudPaint);
      canvas.drawCircle(Offset(c.x + c.width * 0.3, c.y - 4), c.width * 0.25, cloudPaint);
      canvas.drawCircle(Offset(c.x + c.width * 0.6, c.y), c.width * 0.22, cloudPaint);
      canvas.drawCircle(Offset(c.x + c.width * 0.3, c.y + 2), c.width * 0.2, cloudPaint);
    }

    // Buildings
    for (final b in _buildings) {
      if (b.x < 400 && b.x + b.width > 0) {
        final by = 620 - b.height;

        // Building body
        final buildingPaint = Paint()..color = b.color;
        canvas.drawRect(
          Rect.fromLTWH(b.x, by, b.width, b.height),
          buildingPaint,
        );

        // Windows
        final windowPaint = Paint()..color = const Color(0x80FFEB3B);
        final windowSize = 6.0;
        final spacing = 10.0;
        final cols = ((b.width - 6) / spacing).floor();
        final rows = ((b.height - 6) / spacing).floor();
        for (int cx = 0; cx < cols && cx < 3; cx++) {
          for (int ry = 0; ry < rows && ry < 6; ry++) {
            final lit = ((cx + ry + (b.x ~/ 10)) % 3) != 1;
            if (lit) {
              canvas.drawRect(
                Rect.fromLTWH(
                  b.x + 4 + cx * spacing,
                  by + 4 + ry * spacing,
                  windowSize,
                  windowSize,
                ),
                windowPaint,
              );
            }
          }
        }

        // Roof edge
        final roofPaint = Paint()
          ..color = const Color(0xFF616161)
          ..strokeWidth = 2;
        canvas.drawLine(Offset(b.x, by), Offset(b.x + b.width, by), roofPaint);
      }
    }
  }
}

class _Building {
  double x;
  final double width;
  final double height;
  final Color color;

  _Building({
    required this.x,
    required this.width,
    required this.height,
    required this.color,
  });
}

class _Cloud {
  double x;
  double y;
  final double width;
  final double speed;
  final double alpha;

  _Cloud({
    required this.x,
    required this.y,
    required this.width,
    required this.speed,
    required this.alpha,
  });
}
