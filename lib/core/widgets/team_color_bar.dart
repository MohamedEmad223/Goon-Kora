import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:material_ui/material_ui.dart';

/// A small block in the team's color, for rows too small for a shirt.
class TeamColorBar extends StatelessWidget {
  const TeamColorBar({super.key, required this.team, required this.height});

  final Team team;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14.r,
      height: height,
      decoration: BoxDecoration(
        color: team.kitFor(Theme.of(context).brightness).shirt,
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
  }
}
