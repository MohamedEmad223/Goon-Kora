import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/match_score.dart';
import 'package:goon_kora/core/widgets/match_status_tag.dart';
import 'package:goon_kora/core/widgets/match_team.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/day_matches.dart';

/// The day's big match.
class FeaturedMatchCard extends StatelessWidget {
  const FeaturedMatchCard({
    super.key,
    required this.featured,
    required this.onTap,
  });

  final FeaturedMatch featured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.fromLTRB(18.r, 18.r, 18.r, 16.r),
          decoration: BoxDecoration(
            color: palette.featured,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StatusRow(featured: featured),
              SizedBox(height: 10.r),
              _TeamsRow(featured: featured),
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
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.featured});

  final FeaturedMatch featured;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        MatchStatusTag(
          match: featured.match,
          upcomingLabel: 'الماتش الكبير',
          // The card is navy in light mode and yellow in dark mode.
          isOnDark: Theme.of(context).brightness == Brightness.light,
        ),
        SizedBox(width: 8.r),
        Expanded(
          child: Text(
            featured.caption,
            textAlign: TextAlign.end,
            style: AppStyles.regular13
                .copyWith(color: AppPalette.of(context).featuredCaption),
          ),
        ),
      ],
    );
  }
}

class _TeamsRow extends StatelessWidget {
  const _TeamsRow({required this.featured});

  final FeaturedMatch featured;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final match = featured.match;

    // The home team comes first, so it is on the right.
    return Row(
      children: [
        MatchTeam(
          team: match.home,
          shirtSize: 60.r,
          textColor: palette.featuredText,
        ),
        Expanded(
          child: MatchScore(
            match: match,
            size: 92,
            lineHeight: 104,
            color: palette.featuredScore,
            dashColor: palette.featuredText,
          ),
        ),
        MatchTeam(
          team: match.away,
          shirtSize: 60.r,
          textColor: palette.featuredText,
        ),
      ],
    );
  }
}
