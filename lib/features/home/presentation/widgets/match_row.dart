import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/football_match.dart';
import 'match_row_result.dart';
import 'match_row_team.dart';

/// One match in the list, with the home team on the right.
class MatchRow extends StatelessWidget {
  const MatchRow({super.key, required this.match});

  final FootballMatch match;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: 62.r),
      child: Row(
        spacing: 8.r,
        children: [
          Expanded(child: MatchRowTeam.home(match.home)),
          SizedBox(width: 72.r, child: MatchRowResult(match: match)),
          Expanded(child: MatchRowTeam.away(match.away)),
        ],
      ),
    );
  }
}
