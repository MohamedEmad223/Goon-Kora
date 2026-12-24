import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/team_color_bar.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_event.dart';
import 'event_icon.dart';

/// One event. Goals are yellow, so they stand out from the rest.
class EventRow extends StatelessWidget {
  const EventRow({super.key, required this.event, required this.team});

  final MatchEvent event;
  final Team team;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isGoal = event is GoalEvent;
    final textColor = isGoal ? AppColors.navy : colors.onSurface;

    return Container(
      constraints: BoxConstraints(minHeight: 72.r),
      padding: EdgeInsets.symmetric(horizontal: 14.r, vertical: 12.r),
      decoration: BoxDecoration(
        color: isGoal ? AppColors.yellow : colors.surface,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        spacing: 10.r,
        children: [
          SizedBox(
            width: 52.r,
            child: Text(
              '${event.minute}',
              style: AppStyles.display(30, lineHeight: 34)
                  .copyWith(color: textColor),
            ),
          ),
          SizedBox(width: 40.r, child: Center(child: EventIcon(event: event))),
          Expanded(
            child: _EventText(
              event: event,
              titleColor: textColor,
              subtitleColor: isGoal ? textColor : colors.onSurfaceVariant,
            ),
          ),
          SizedBox(
            width: 16.r,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: TeamColorBar(team: team, height: 28.r),
            ),
          ),
        ],
      ),
    );
  }
}

class _EventText extends StatelessWidget {
  const _EventText({
    required this.event,
    required this.titleColor,
    required this.subtitleColor,
  });

  final MatchEvent event;
  final Color titleColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    final (title, subtitle) = switch (event) {
      GoalEvent(:final scorer, :final assist?) => (scorer, 'أسيست: $assist'),
      GoalEvent(:final scorer) => (scorer, 'جول'),
      SubstitutionEvent(:final playerIn, :final playerOut) => (
          'نزل $playerIn',
          'خرج $playerOut',
        ),
      YellowCardEvent(:final player) => (player, 'إنذار'),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyles.bold15.copyWith(color: titleColor, height: 24 / 15),
        ),
        Text(
          subtitle,
          style: AppStyles.regular13
              .copyWith(color: subtitleColor, height: 20 / 13),
        ),
      ],
    );
  }
}
