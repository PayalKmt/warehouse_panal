import 'package:flutter/material.dart';

class RealisticFoldedCornerPainter extends CustomPainter {
  final Color foldColor;

  RealisticFoldedCornerPainter({required this.foldColor});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Define Color Shades
    // The main color of the paper fold (outer face)
    Color mainFoldColor = foldColor;
    // A darker shade for the shadow/inner edge
    Color shadowColor = Color.lerp(foldColor, Colors.black, 0.2)!;
    // A lighter shade for the highlighted/front face
    Color highlightColor = Color.lerp(foldColor, Colors.white, 0.3)!;

    // 2. Draw the main fold (the largest triangle - 'back' face)
    // This is the entire yellow/orange area
    Paint backPaint = Paint()..color = mainFoldColor;
    Path backPath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(backPath, backPaint);

    // 3. Draw the Shadow/Crease (inner-most fold)
    // This simulates the paper being pulled away from the main card.
    Paint shadowPaint = Paint()..color = shadowColor;
    Path shadowPath = Path()
      ..moveTo(size.width * 0.7, 0) // Starts 70% from left, at the top
      ..lineTo(size.width, 0) // Goes to top-right corner
      ..lineTo(size.width, size.height * 0.7) // Ends 70% from top, at the right
      ..close();
    canvas.drawPath(shadowPath, shadowPaint);

    // 4. Draw the Highlight (front-most face)
    // This simulates the front surface of the paper fold being lit.
    Paint highlightPaint = Paint()..color = highlightColor;
    Path highlightPath = Path()
      ..moveTo(0, 0) // Top-left of the CustomPaint box (not the card)
      ..lineTo(size.width * 0.7, 0) // Ends 70% from left, at the top
      ..lineTo(0, size.height * 0.7) // Ends 70% from top, at the left
      ..close();
    canvas.drawPath(highlightPath, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}