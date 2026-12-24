import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_details.dart';
import '../../data/models/match_event.dart';
import '../match_palette.dart';

/// Each team's scorers with the minute of their goals.
class ScorersRow extends StatelessWidget {
  const ScorersRow({super.key, required this.details});

  final MatchDetails details;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _scorers(TeamSide.home, TextAlign.start)),
        Expanded(child: _scorers(TeamSide.away, TextAlign.end)),
      ],
    );
  }

  Widget _scorers(TeamSide side, TextAlign align) {
    final goals = details.goals(side);
    if (goals.isEmpty) return const SizedBox.shrink();

    return Text(
      [for (final goal in goals) '${goal.scorer} ${goal.minute}'].join('\n'),
      textAlign: align,
      style: AppStyles.regular13
          .copyWith(color: MatchPalette.scorers, height: 22 / 13),
    );
  }
}
