import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/widgets/match_score.dart';
import 'package:goon_kora/core/widgets/match_team.dart';
import 'package:goon_kora/core/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_details.dart';
import '../match_palette.dart';
import 'match_top_bar.dart';
import 'scorers_row.dart';

class MatchHeader extends StatelessWidget {
  const MatchHeader({
    super.key,
    required this.match,
    required this.details,
    required this.alertsOn,
    required this.onAlertsPressed,
  });

  final FootballMatch match;
  final MatchDetails details;
  final bool alertsOn;
  final VoidCallback onAlertsPressed;

  @override
  Widget build(BuildContext context) {
    return ScreenHeader(
      color: MatchPalette.of(context).header,
      padding: EdgeInsets.fromLTRB(16.r, 14.r, 16.r, 18.r),
      child: Column(
        spacing: 6.r,
        children: [
          MatchTopBar(
            match: match,
            alertsOn: alertsOn,
            onAlertsPressed: onAlertsPressed,
          ),
          // The home team comes first, so it is on the right.
          Row(
            children: [
              _team(match.home),
              Expanded(
                child: MatchScore(
                  match: match,
                  size: 112,
                  lineHeight: 116,
                  color: AppColors.yellow,
                  dashColor: Colors.white,
                ),
              ),
              _team(match.away),
            ],
          ),
          ScorersRow(details: details),
        ],
      ),
    );
  }

  Widget _team(Team team) =>
      MatchTeam(team: team, shirtSize: 64.r, textColor: Colors.white);
}
