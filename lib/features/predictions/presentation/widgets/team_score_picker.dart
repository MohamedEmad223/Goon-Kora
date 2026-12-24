import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/shirt_icon.dart';
import 'package:material_ui/material_ui.dart';

import 'score_stepper.dart';

/// A team's shirt and name above the buttons that change its score.
class TeamScorePicker extends StatelessWidget {
  const TeamScorePicker({
    super.key,
    required this.team,
    required this.score,
    required this.onChanged,
  });

  final Team team;
  final int score;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: 8.r,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            spacing: 6.r,
            children: [
              ShirtIcon(kit: team.kitFor(theme.brightness), size: 26.r),
              Text(
                team.name,
                style: AppStyles.semiBold14
                    .copyWith(color: theme.colorScheme.onSurface),
              ),
            ],
          ),
        ),
        ScoreStepper(
          score: score,
          increaseLabel: 'زود جول لـ${team.name}',
          decreaseLabel: 'نقص جول من ${team.name}',
          onChanged: onChanged,
        ),
      ],
    );
  }
}
