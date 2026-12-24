import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import 'shirt_icon.dart';

/// A team's shirt with its name below, shown beside the score.
class MatchTeam extends StatelessWidget {
  const MatchTeam({
    super.key,
    required this.team,
    required this.shirtSize,
    required this.textColor,
  });

  final Team team;
  final double shirtSize;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92.r,
      child: Column(
        children: [
          ShirtIcon(
            kit: team.kitFor(Theme.of(context).brightness),
            size: shirtSize,
          ),
          SizedBox(height: 6.r),
          Text(
            team.name,
            textAlign: TextAlign.center,
            style: AppStyles.semiBold14
                .copyWith(color: textColor, height: 20 / 14),
          ),
        ],
      ),
    );
  }
}
