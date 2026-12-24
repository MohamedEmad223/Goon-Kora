import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/helpers/kickoff_formatting.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/prediction.dart';
import 'team_score_picker.dart';

/// One match with a score picker for each team.
class PredictionCard extends StatelessWidget {
  const PredictionCard({
    super.key,
    required this.prediction,
    required this.onHomeChanged,
    required this.onAwayChanged,
  });

  final Prediction prediction;

  /// Called with 1 or -1.
  final ValueChanged<int> onHomeChanged;
  final ValueChanged<int> onAwayChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final match = prediction.match;
    final kickoff = match.kickoff;

    return Container(
      padding: EdgeInsets.fromLTRB(14.r, 12.r, 14.r, 14.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        spacing: 8.r,
        children: [
          Text(
            '${prediction.dayLabel}، ${kickoff.clock} ${kickoff.periodLabel}',
            style: AppStyles.regular12
                .copyWith(color: colors.onSurfaceVariant, height: 18 / 12),
          ),
          // The home team comes first, so it is on the right.
          Row(
            spacing: 14.r,
            children: [
              Expanded(
                child: TeamScorePicker(
                  team: match.home,
                  score: prediction.homeScore,
                  onChanged: onHomeChanged,
                ),
              ),
              Expanded(
                child: TeamScorePicker(
                  team: match.away,
                  score: prediction.awayScore,
                  onChanged: onAwayChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
