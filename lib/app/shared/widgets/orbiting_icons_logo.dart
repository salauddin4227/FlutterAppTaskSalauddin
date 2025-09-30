import 'dart:math';
import 'package:flutter/material.dart';

class OrbitingIconsDisplay extends StatelessWidget {
  const OrbitingIconsDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the radii for the two circles
    const double outerOrbitRadius = 150.0;
    const double innerCircleRadius = 100.0;

    return Container(
      width: outerOrbitRadius * 2.3,
      height: outerOrbitRadius * 2.3,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Layer 1: The outer dashed circle
          CustomPaint(
            size: Size(outerOrbitRadius * 2, outerOrbitRadius * 2),
            painter: DashedCirclePainter(),
          ),

          // Layer 2: The inner dashed circle
          CustomPaint(
            size: Size(innerCircleRadius * 2, innerCircleRadius * 2),
            painter: DashedCirclePainter(),
          ),

          // Layer 3: The central image
          SizedBox(
            width: (innerCircleRadius - 20) * 2,
            height: (innerCircleRadius - 20) * 2,
            child: ClipOval(
              child: Image.asset("assets/icon/mobile.png")
            ),
          ),

          // Layer 4: The orbiting traffic signs
          _buildOrbitingSign(outerOrbitRadius, -130, const _TriangularSign(icon: Icons.priority_high_rounded)),
          _buildOrbitingSign(outerOrbitRadius, -35, const _CircularSign(child: _PriorityArrows())),
          _buildOrbitingSign(outerOrbitRadius, 20, const _TriangularSign(icon: Icons.directions_walk)),
          _buildOrbitingSign(outerOrbitRadius, 80, const _CircularSign(child: _NoTurnSign(left: false))),
          _buildOrbitingSign(outerOrbitRadius, 150, const _CircularSign(child: _NoTurnSign(left: true))),
        ],
      ),
    );
  }

  /// Helper to position the orbiting signs
  Widget _buildOrbitingSign(double radius, double angleDegrees, Widget child) {
    final double angleRadians = angleDegrees * pi / 180.0;
    final Offset position = Offset(
      radius * cos(angleRadians),
      radius * sin(angleRadians),
    );
    return Transform.translate(offset: position, child: child);
  }
}

// PAINTERS AND SIGN WIDGETS

class DashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double radius = size.width / 2;
    final Paint paint = Paint()
      ..color = Colors.grey.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const double dashWidth = 5;
    const double dashSpace = 5;
    double startAngle = 0.0;

    final circumference = 2 * pi * radius;
    final totalDashSpace = dashWidth + dashSpace;
    final dashCount = (circumference / totalDashSpace).floor();

    for (int i = 0; i < dashCount; i++) {
      final start = startAngle;
      final sweep = dashWidth / radius;
      canvas.drawArc(
          Rect.fromCircle(center: Offset(radius, radius), radius: radius),
          start,
          sweep,
          false,
          paint);
      startAngle += totalDashSpace / radius;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _TriangularSign extends StatelessWidget {
  final IconData icon;
  const _TriangularSign({required this.icon});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: TrianglePainter(),
      size: const Size(40, 40),
      child: SizedBox(
        width: 40,
        height: 40,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Icon(icon,
                size: 22,
                color: icon == Icons.priority_high_rounded
                    ? Colors.black
                    : Colors.black87),
          ),
        ),
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint fillPaint = Paint()..color = Colors.white;
    final Paint borderPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final Path path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CircularSign extends StatelessWidget {
  final Widget child;
  const _CircularSign({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.red, width: 3),
      ),
      child: child,
    );
  }
}

class _NoTurnSign extends StatelessWidget {
  final bool left;
  const _NoTurnSign({required this.left});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Icon(
          left ? Icons.turn_left_rounded : Icons.turn_right_rounded,
          size: 24,
          color: Colors.black,
        ),
        Transform.rotate(
          angle: pi / 4,
          child: Container(
              width: 2.5, height: 30, color: Colors.red.withOpacity(0.8)),
        )
      ],
    );
  }
}

class _PriorityArrows extends StatelessWidget {
  const _PriorityArrows();
  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.arrow_upward_rounded, color: Colors.black, size: 16),
        Icon(Icons.arrow_downward_rounded, color: Colors.red, size: 16),
      ],
    );
  }
}
