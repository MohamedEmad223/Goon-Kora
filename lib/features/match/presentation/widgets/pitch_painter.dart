import 'package:material_ui/material_ui.dart';

/// Draws the lines of a football pitch.
class PitchPainter extends CustomPainter {
  const PitchPainter(this.color);

  final Color color;

  // Sizes from the design, where the pitch is 358 x 410.
  static const double _designWidth = 358;
  static const double _designHeight = 410;
  static const double _margin = 12;
  static const double _boxWidth = 170;
  static const double _boxHeight = 56;
  static const double _circleRadius = 46;
  static const double _lineWidth = 2;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.height / _designHeight;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _lineWidth * scale;

    final field = (Offset.zero & size).deflate(_margin * scale);
    // Only the penalty boxes widen with the pitch; the circle stays round.
    final boxWidth = _boxWidth * size.width / _designWidth;
    final boxHeight = _boxHeight * scale;
    final boxLeft = field.center.dx - boxWidth / 2;

    canvas
      ..drawRect(field, paint)
      ..drawLine(field.centerLeft, field.centerRight, paint)
      ..drawCircle(field.center, _circleRadius * scale, paint)
      ..drawRect(
        Rect.fromLTWH(boxLeft, field.top, boxWidth, boxHeight),
        paint,
      )
      ..drawRect(
        Rect.fromLTWH(boxLeft, field.bottom - boxHeight, boxWidth, boxHeight),
        paint,
      );
  }

  @override
  bool shouldRepaint(PitchPainter oldDelegate) => color != oldDelegate.color;
}
