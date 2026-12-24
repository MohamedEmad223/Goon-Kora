import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/day_matches.dart';
import '../home_palette.dart';
import 'featured_match_score.dart';
import 'featured_match_team.dart';
import 'match_status_tag.dart';

/// The day's big match.
class FeaturedMatchCard extends StatelessWidget {
  const FeaturedMatchCard({super.key, required this.featured});

  final FeaturedMatch featured;

  @override
  Widget build(BuildContext context) {
    final palette = HomePalette.of(context);
    final match = featured.match;

    return Container(
      padding: EdgeInsets.fromLTRB(18.r, 18.r, 18.r, 16.r),
      decoration: BoxDecoration(
        color: palette.featured,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MatchStatusTag(match: match),
              SizedBox(width: 8.r),
              Expanded(
                child: Text(
                  featured.caption,
                  textAlign: TextAlign.end,
                  style: AppStyles.regular13
                      .copyWith(color: palette.featuredCaption),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.r),
          // The home team comes first, so it is on the right.
          Row(
            children: [
              FeaturedMatchTeam(team: match.home),
              Expanded(child: FeaturedMatchScore(match: match)),
              FeaturedMatchTeam(team: match.away),
            ],
          ),
          SizedBox(height: 10.r),
          Divider(height: 1, thickness: 1, color: palette.featuredLine),
          SizedBox(height: 12.r),
          Text(
            featured.note,
            textAlign: TextAlign.center,
            style: AppStyles.regular14
                .copyWith(color: palette.featuredText, height: 22 / 14),
          ),
        ],
      ),
    );
  }
}
