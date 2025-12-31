import 'package:get/get.dart';
import 'package:flutter/animation.dart' as flutter_animation;
import '../models/firework.dart';
import '../models/confetti.dart';
import 'dart:math' as math;

class NewYearAnimationController extends GetxController
    with GetTickerProviderStateMixin {
  late flutter_animation.AnimationController animationController;
  late flutter_animation.AnimationController textAnimationController;
  late flutter_animation.AnimationController dashAnimationController;

  final List<Firework> fireworks = [];
  final List<Confetti> confetti = [];

  @override
  void onInit() {
    super.onInit();
    _initializeAnimationControllers();
    _initializeFireworks();
    _initializeConfetti();
  }

  void _initializeAnimationControllers() {
    animationController = flutter_animation.AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
    )
      ..addListener(() {
        _updateFireworks();
        _updateConfetti();
        update();
      })
      ..repeat();

    textAnimationController = flutter_animation.AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..forward();

    dashAnimationController = flutter_animation.AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  void _initializeFireworks() {
    for (int i = 0; i < 3; i++) {
      Future.delayed(Duration(milliseconds: i * 800), () {
        fireworks.add(Firework());
        update();
      });
    }
  }

  void _initializeConfetti() {
    for (int i = 0; i < 50; i++) {
      confetti.add(Confetti());
    }
  }

  void _updateFireworks() {
    fireworks.removeWhere((f) => f.isDead);
    for (var firework in fireworks) {
      firework.update();
    }
    if (fireworks.length < 3 && math.Random().nextDouble() < 0.03) {
      fireworks.add(Firework());
    }
  }

  void _updateConfetti() {
    for (var c in confetti) {
      c.update();
    }
  }

  @override
  void onClose() {
    animationController.dispose();
    textAnimationController.dispose();
    dashAnimationController.dispose();
    super.onClose();
  }
}
