import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Says whether a match is live, finished or still to come.
class MatchStatusTag extends StatelessWidget {
  const MatchStatusTag({
    super.key,
    required this.match,
    required this.upcomingLabel,
    required this.isOnDark,
  });

  final FootballMatch match;

  /// Shown before the match starts.
  final String upcomingLabel;

  /// Whether the tag sits on a dark background.
  final bool isOnDark;

  @override
  Widget build(BuildContext context) {
    final (label, background, textColor) = switch (match) {
      LiveMatch(:final minute) => (
          'لايف، الدقيقة $minute',
          AppColors.blue,
          Colors.white,
        ),
      FinishedMatch() => ('انتهت', Colors.white, AppColors.navy),
      UpcomingMatch() when isOnDark => (
          upcomingLabel,
          AppColors.yellow,
          AppColors.navy,
        ),
      UpcomingMatch() => (upcomingLabel, AppColors.navy, Colors.white),
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 4.r),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(label, style: AppStyles.bold13.copyWith(color: textColor)),
    );
  }
}
