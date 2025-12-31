import 'package:flutter/material.dart';
import 'dart:math' as math;

class Confetti {
  double x = math.Random().nextDouble();
  double y = -math.Random().nextDouble() * 0.5;
  double vx = (math.Random().nextDouble() - 0.5) * 0.002;
  double vy = math.Random().nextDouble() * 0.005 + 0.002;
  double rotation = math.Random().nextDouble() * 2 * math.pi;
  double rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.2;
  Color color = [
    const Color(0xFF54C5F8),
    const Color(0xFF027DFD),
    const Color(0xFF0553B1),
    const Color(0xFFFFA000),
    Colors.yellow,
    Colors.white,
  ][math.Random().nextInt(6)];

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;
    if (y > 1.2) {
      y = -0.1;
      x = math.Random().nextDouble();
    }
  }
}
