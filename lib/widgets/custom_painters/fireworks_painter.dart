import 'package:flutter/material.dart';
import '../../models/firework.dart';

class FireworksPainter extends CustomPainter {
  final List<Firework> fireworks;

  FireworksPainter(this.fireworks);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (var firework in fireworks) {
      if (!firework.exploded) {
        paint.color = firework.color;
        canvas.drawCircle(
          Offset(firework.x * size.width, firework.y * size.height),
          4,
          paint,
        );
      } else {
        for (var particle in firework.particles) {
          paint.color =
              particle.color.withOpacity(particle.life.clamp(0.0, 1.0));
          canvas.drawCircle(
            Offset(particle.x * size.width, particle.y * size.height),
            3,
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(FireworksPainter oldDelegate) => true;
}
