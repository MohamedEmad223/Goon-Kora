import 'package:material_ui/material_ui.dart';

import '../../data/models/team.dart';

/// A shirt in the team's colors, used in place of a club logo.
class ShirtIcon extends StatelessWidget {
  const ShirtIcon({super.key, required this.kit, required this.size});

  final TeamKit kit;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _ShirtPainter(kit));
  }
}

class _ShirtPainter extends CustomPainter {
  const _ShirtPainter(this.kit);

  final TeamKit kit;

  // The shapes are drawn on a 24 x 24 grid.
  static const double _grid = 24;
  static const Rect _stripe = Rect.fromLTRB(10.5, 4.6, 13.5, 21);

  static final Path _shirt = Path()
    ..addPolygon(const [
      Offset(8, 3),
      Offset(3, 6),
      Offset(5, 11),
      Offset(7, 10),
      Offset(7, 21),
      Offset(17, 21),
      Offset(17, 10),
      Offset(19, 11),
      Offset(21, 6),
      Offset(16, 3),
    ], false)
    ..cubicTo(15, 5, 9, 5, 8, 3)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / _grid)
      ..drawPath(_shirt, Paint()..color = kit.shirt)
      ..drawRect(_stripe, Paint()..color = kit.stripe);
  }

  @override
  bool shouldRepaint(_ShirtPainter oldDelegate) => kit != oldDelegate.kit;
}
