import 'package:flutter/material.dart';
import '../../../theme/garda_colors.dart';

class GardaLogoHeader extends StatelessWidget {
  const GardaLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 34,
          height: 36,
          child: CustomPaint(
            painter: _GardaShieldPainter(),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Garda',
          style: TextStyle(
            color: GardaColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _GardaShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shieldPaint = Paint()
      ..color = Colors.white.withOpacity(0.92)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.3
      ..strokeJoin = StrokeJoin.round;

    final shieldPath = Path()
      ..moveTo(w * 0.5, h * 0.06)
      ..lineTo(w * 0.90, h * 0.22)
      ..lineTo(w * 0.90, h * 0.48)
      ..quadraticBezierTo(w * 0.90, h * 0.78, w * 0.50, h * 0.94)
      ..quadraticBezierTo(w * 0.10, h * 0.78, w * 0.10, h * 0.48)
      ..lineTo(w * 0.10, h * 0.22)
      ..close();

    canvas.drawPath(
      shieldPath,
      Paint()..color = GardaColors.primary.withOpacity(0.28),
    );
    canvas.drawPath(shieldPath, shieldPaint);

    final pulsePaint = Paint()
      ..color = const Color(0xFF93C5FD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final pulsePath = Path()
      ..moveTo(w * 0.14, h * 0.50)
      ..lineTo(w * 0.34, h * 0.50)
      ..lineTo(w * 0.42, h * 0.32)
      ..lineTo(w * 0.54, h * 0.68)
      ..lineTo(w * 0.63, h * 0.44)
      ..lineTo(w * 0.70, h * 0.50)
      ..lineTo(w * 0.86, h * 0.50);

    canvas.drawPath(pulsePath, pulsePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}