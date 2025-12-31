import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'particle.dart';

class Firework {
  double x = math.Random().nextDouble();
  double y = 0.9;
  double targetY = 0.2 + math.Random().nextDouble() * 0.3;
  List<Particle> particles = [];
  bool exploded = false;
  bool isDead = false;
  Color color = [
    const Color(0xFF54C5F8),
    const Color(0xFF027DFD),
    const Color(0xFFFFA000),
    Colors.yellow,
    Colors.white,
  ][math.Random().nextInt(5)];

  void update() {
    if (!exploded) {
      y -= 0.02;
      if (y <= targetY) {
        explode();
      }
    } else {
      particles.removeWhere((p) => p.isDead);
      for (var particle in particles) {
        particle.update();
      }
      if (particles.isEmpty) {
        isDead = true;
      }
    }
  }

  void explode() {
    exploded = true;
    for (int i = 0; i < 50; i++) {
      particles.add(Particle(x, y, color));
    }
  }
}
