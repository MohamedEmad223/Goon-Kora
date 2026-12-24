import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/team_color_bar.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/standing.dart';
import 'standings_columns.dart';

class StandingsRow extends StatelessWidget {
  const StandingsRow({super.key, required this.standing});

  final Standing standing;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    final bigNumber =
        AppStyles.display(22, lineHeight: 28).copyWith(color: color);
    final smallNumber = AppStyles.medium14.copyWith(color: color);
    final difference = standing.goalDifference;

    return StandingsColumns(
      minHeight: 47.r,
      rank: Text('${standing.rank}', style: bigNumber),
      team: _TeamName(team: standing.team),
      played: Text('${standing.played}', style: smallNumber),
      goalDifference: Text(
        difference > 0 ? '+$difference' : '$difference',
        // Keeps the sign to the left of the number.
        textDirection: TextDirection.ltr,
        style: smallNumber,
      ),
      points: Text('${standing.points}', style: bigNumber),
    );
  }
}

class _TeamName extends StatelessWidget {
  const _TeamName({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 9.r,
      children: [
        TeamColorBar(team: team, height: 22.r),
        Expanded(
          child: Text(
            team.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.semiBold14
                .copyWith(color: Theme.of(context).colorScheme.onSurface),
          ),
        ),
      ],
    );
  }
}
