import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/pill_tabs.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/lineup_player.dart';
import '../../data/models/match_event.dart';
import '../match_palette.dart';
import 'empty_details.dart';
import 'lineup_pitch.dart';

/// One team's lineup on a pitch, with a switch between the teams.
class LineupView extends StatelessWidget {
  const LineupView({
    super.key,
    required this.match,
    required this.side,
    required this.players,
    required this.onSideSelected,
  });

  final FootballMatch match;
  final TeamSide side;
  final List<LineupPlayer> players;
  final ValueChanged<TeamSide> onSideSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10.r,
      children: [
        PillTabs(
          labels: [match.home.name, match.away.name],
          selectedIndex: side.index,
          onSelected: (index) => onSideSelected(TeamSide.values[index]),
          idleColor: MatchPalette.of(context).idleTeamTab,
          textStyle: AppStyles.semiBold14,
        ),
        if (players.isEmpty)
          const EmptyDetails('التشكيل لسه منزلش')
        else
          LineupPitch(players: players, side: side),
      ],
    );
  }
}
