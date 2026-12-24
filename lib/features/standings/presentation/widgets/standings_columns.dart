import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Lays out one row of the table, so titles and numbers line up.
class StandingsColumns extends StatelessWidget {
  const StandingsColumns({
    super.key,
    required this.minHeight,
    required this.rank,
    required this.team,
    required this.played,
    required this.goalDifference,
    required this.points,
  });

  final double minHeight;
  final Widget rank;
  final Widget team;
  final Widget played;
  final Widget goalDifference;
  final Widget points;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight),
      child: Row(
        children: [
          _cell(12, _number(rank)),
          _cell(
            46,
            Align(
              alignment: AlignmentDirectional.centerStart,
              heightFactor: 1,
              child: team,
            ),
          ),
          _cell(12, _number(played)),
          _cell(15, _number(goalDifference)),
          _cell(15, _number(points)),
        ],
      ),
    );
  }

  /// [width] is a percentage of the row.
  Widget _cell(int width, Widget child) => Expanded(
        flex: width,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.r),
          child: child,
        ),
      );

  Widget _number(Widget child) =>
      FittedBox(fit: BoxFit.scaleDown, child: child);
}
