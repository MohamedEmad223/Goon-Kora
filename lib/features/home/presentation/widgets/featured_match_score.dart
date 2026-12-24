import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/football_match.dart';
import '../home_palette.dart';
import '../match_formatting.dart';

/// The score, or the kickoff time before the match starts.
class FeaturedMatchScore extends StatelessWidget {
  const FeaturedMatchScore({super.key, required this.match});

  final FootballMatch match;

  @override
  Widget build(BuildContext context) {
    // Shrinks to fit two-digit scores and narrow screens.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: switch (match) {
        UpcomingMatch(:final kickoff) => _BigText(kickoff.clock, size: 58),
        StartedMatch(:final homeScore, :final awayScore) => Row(
            spacing: 14.r,
            children: [
              _BigText('$homeScore', size: 92),
              Container(
                width: 14.r,
                height: 6.r,
                color: HomePalette.of(context).featuredText,
              ),
              _BigText('$awayScore', size: 92),
            ],
          ),
      },
    );
  }
}

class _BigText extends StatelessWidget {
  const _BigText(this.text, {required this.size});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppStyles.display(size, lineHeight: 104)
          .copyWith(color: HomePalette.of(context).featuredScore),
    );
  }
}
