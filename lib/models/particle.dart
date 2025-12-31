import 'package:flutter/material.dart';
import 'dart:math' as math;

class Particle {
  double x, y;
  late double vx;
  late double vy;
  double life = 1.0;
  bool isDead = false;
  Color color;

  Particle(this.x, this.y, this.color) {
    double angle = math.Random().nextDouble() * 2 * math.pi;
    double speed = math.Random().nextDouble() * 0.015 + 0.005;
    vx = math.cos(angle) * speed;
    vy = math.sin(angle) * speed;
  }

  void update() {
    x += vx;
    y += vy;
    vy += 0.0005;
    life -= 0.02;
    if (life <= 0) {
      isDead = true;
    }
  }
}
