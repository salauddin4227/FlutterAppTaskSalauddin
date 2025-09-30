import 'dart:math';
import 'package:flutter/material.dart';

class NewOrbitingIconsDisplay extends StatelessWidget {
  const NewOrbitingIconsDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the radii for the two circles
    const double outerOrbitRadius = 150.0;
    const double innerOrbitRadius = 100.0;

    // Define the list of colorful circles to be displayed
    // You can easily add, remove, or modify these circles
    final List<Map<String, dynamic>> _orbitingCircles = [
      // Circles around the outer orbit
      {'orbit': outerOrbitRadius, 'angle': 5, 'size': 18.0, 'color': Colors.cyan, 'offset': -15.0},
      {'orbit': outerOrbitRadius, 'angle': 140, 'size': 12.0, 'color': Colors.green, 'offset': -25.0},
      {'orbit': outerOrbitRadius, 'angle': 225, 'size': 15.0, 'color': const Color.fromARGB(255, 38, 108, 230), 'offset': -12.0},
      

      // Circles around the inner orbit
      {'orbit': innerOrbitRadius, 'angle': 75, 'size': 10.0, 'color': const Color.fromARGB(255, 38, 108, 230), 'offset': 15.0},
      {'orbit': innerOrbitRadius, 'angle': 330, 'size': 9.0, 'color': Colors.amber, 'offset': 10.0},
    ];


    return Center(
      child: Container(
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
              size: Size(innerOrbitRadius * 2, innerOrbitRadius * 2),
              painter: DashedCirclePainter(),
            ),

            // Layer 3: The central image (replace with your new logo)
            SizedBox(
              width: (innerOrbitRadius - 20) * 2,
              height: (innerOrbitRadius - 20) * 2,
              child: ClipOval(
                // IMPORTANT: Make sure you have an image at this path in your assets
                child: Image.asset("assets/icon/mobile2.png"),
              ),
            ),

            // Layer 4: The orbiting colorful circles
            ..._orbitingCircles.map((circleData) {
              return _buildOrbitingCircle(
                circleData['orbit'].toDouble(),
                circleData['angle'].toDouble(),
                circleData['offset'].toDouble(),
                _ColorfulCircle(
                  size: circleData['size'].toDouble(),
                  color: circleData['color'],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  /// Helper to position the orbiting elements (circles)
  Widget _buildOrbitingCircle(
      double radius, double angleDegrees, double radialOffset, Widget child) {
    final double effectiveRadius = radius + radialOffset;
    final double angleRadians = angleDegrees * pi / 180.0;
    final Offset position = Offset(
      effectiveRadius * cos(angleRadians),
      effectiveRadius * sin(angleRadians),
    );
    return Transform.translate(offset: position, child: child);
  }
}

/// A simple widget to draw a colored circle.
class _ColorfulCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _ColorfulCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}


/// Painter for the dashed circles.
class DashedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double radius = size.width / 2;
    final Paint paint = Paint()
      ..color = Colors.grey.withAlpha((0.5 * 255).toInt())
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



