import 'dart:math';
import 'package:flutter/material.dart';

class SnowEffect extends StatefulWidget {
  const SnowEffect({super.key});

  @override
  State<SnowEffect> createState() => _SnowEffectState();
}

// La neige qui tombe en fond d'écran
class _SnowEffectState extends State<SnowEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<SnowFlake> _snowFlakes = [];
  final int _snowFlakeCount = 100;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    // Initialisation des flocons de neige
    final random = Random();
    for (int i = 0; i < _snowFlakeCount; i++) {
      _snowFlakes.add(
        SnowFlake(
          x: random.nextDouble(),
          y: random.nextDouble(),
          radius: random.nextDouble() * 3 + 1,
          speed: random.nextDouble() * 0.5 + 0.2,
          swing: random.nextDouble() * 0.02 - 0.01,
        ),
      );
    }

    // Mise à jour des flocons à chaque frame
    _controller.addListener(() {
      if (mounted) {
        setState(() {
          for (var flake in _snowFlakes) {
            flake.fall();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Affichage des flocons de neige
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: SnowPainter(_snowFlakes), child: Container());
  }
}

class SnowFlake {
  double x;
  double y;
  final double radius;
  final double speed;
  final double swing;
  double swingOffset = 0;

  SnowFlake({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.swing,
  });

  // Mise à jour de la position du flocon
  void fall() {
    y += speed * 0.01;
    swingOffset += swing;
    x += sin(swingOffset) * 0.005;

    if (y > 1.0) {
      y = -0.1;
      x = Random().nextDouble();
    }
    if (x > 1.0) {
      x = 0.0;
    } else if (x < 0.0) {
      x = 1.0;
    }
  }
}

// Dessin des flocons de neige
class SnowPainter extends CustomPainter {
  final List<SnowFlake> snowFlakes;

  SnowPainter(this.snowFlakes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    for (var flake in snowFlakes) {
      canvas.drawCircle(
        Offset(flake.x * size.width, flake.y * size.height),
        flake.radius,
        paint,
      );
    }
  }

  // Détermine si le CustomPainter doit être redessiné
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
