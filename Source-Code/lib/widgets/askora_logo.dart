import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Custom vector brand mark for Askora using its indigo and teal palette.
class AskoraLogo extends StatelessWidget {
  const AskoraLogo({
    super.key,
    this.size = 108,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AskoraLogoPainter(),
      ),
    );
  }
}

class _AskoraLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final radius = Radius.circular(size.width * 0.28);
    final rrect = RRect.fromRectAndRadius(rect, radius);

    // Gradient rounded-squircle badge.
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.indigo, AppColors.teal],
      ).createShader(rect);
    canvas.drawRRect(rrect, bgPaint);

    // Subtle inner highlight border.
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.03
      ..color = AppColors.white.withValues(alpha: 0.24);
    canvas.drawRRect(rrect.deflate(size.width * 0.05), borderPaint);

    // Stylized geometric "A" mark representing Askora.
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = AppColors.white;

    final path = Path()
      ..moveTo(size.width * 0.28, size.height * 0.72)
      ..lineTo(size.width * 0.5, size.height * 0.26)
      ..lineTo(size.width * 0.72, size.height * 0.72);
    canvas.drawPath(path, strokePaint);

    // Teal/white answer dot spark in the crossbar position.
    final dotPaint = Paint()..color = AppColors.tealLight;
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.6),
      size.width * 0.068,
      dotPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
