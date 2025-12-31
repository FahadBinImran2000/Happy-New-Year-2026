import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../controllers/new_year_animation_controller.dart';
import '../widgets/custom_painters/stars_painter.dart';
import '../widgets/custom_painters/fireworks_painter.dart';
import '../widgets/custom_painters/confetti_painter.dart';

class NewYearScreen extends StatelessWidget {
  NewYearScreen({super.key});

  final NewYearAnimationController controller = Get.put(NewYearAnimationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF042B59),
              Color(0xFF0553B1),
              Color(0xFF027DFD),
            ],
          ),
        ),
        child: GetBuilder<NewYearAnimationController>(
          builder: (controller) {
            return Stack(
              children: [
                const CustomPaint(
                  painter: StarsPainter(),
                  child: SizedBox.expand(),
                ),
                CustomPaint(
                  painter: FireworksPainter(controller.fireworks),
                  child: const SizedBox.expand(),
                ),
                CustomPaint(
                  painter: ConfettiPainter(controller.confetti),
                  child: const SizedBox.expand(),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDashCharacter(controller),
                      const SizedBox(height: 30),
                      _buildHappyNewYearText(controller),
                      const SizedBox(height: 10),
                      _buildYearText(controller),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildDashCharacter(NewYearAnimationController controller) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, -2),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: controller.textAnimationController,
        curve: Curves.bounceOut,
      )),
      child: AnimatedBuilder(
        animation: controller.dashAnimationController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              0,
              math.sin(controller.dashAnimationController.value * math.pi) * 10,
            ),
            child: Image.asset('assets/images/dash.png'),
          );
        },
      ),
    );
  }

  Widget _buildHappyNewYearText(NewYearAnimationController controller) {
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: controller.textAnimationController,
        curve: Curves.elasticOut,
      ),
      child: Text(
        'Happy New Year',
        style: GoogleFonts.pacifico(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: const [
            Shadow(
              blurRadius: 20,
              color: Color(0xFF54C5F8),
              offset: Offset(0, 0),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildYearText(NewYearAnimationController controller) {
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: controller.textAnimationController,
        curve: const Interval(0.3, 1.0, curve: Curves.elasticOut),
      ),
      child: Stack(
        children: [
          Text(
            '2026',
            style: GoogleFonts.righteous(
              fontSize: 96,
              fontWeight: FontWeight.bold,
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 8
                ..color = const Color(0xFF027DFD).withOpacity(0.5)
                ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) {
              return const LinearGradient(
                colors: [
                  Color(0xFF54C5F8),
                  Color(0xFF54C5F8),
                  Color(0xFFFFFFFF),
                  Color(0xFF54C5F8),
                ],
                stops: [0.0, 0.3, 0.7, 1.0],
              ).createShader(bounds);
            },
            child: Text(
              '2026',
              style: GoogleFonts.righteous(
                fontSize: 96,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
