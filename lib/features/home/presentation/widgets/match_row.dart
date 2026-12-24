import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:material_ui/material_ui.dart';

import 'match_row_result.dart';
import 'match_row_team.dart';

/// One match in the list, with the home team on the right.
class MatchRow extends StatelessWidget {
  const MatchRow({super.key, required this.match, required this.onTap});

  final FootballMatch match;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 62.r),
          child: Row(
            spacing: 8.r,
            children: [
              Expanded(child: MatchRowTeam.home(match.home)),
              SizedBox(width: 72.r, child: MatchRowResult(match: match)),
              Expanded(child: MatchRowTeam.away(match.away)),
            ],
          ),
        ),
      ),
    );
  }
}
