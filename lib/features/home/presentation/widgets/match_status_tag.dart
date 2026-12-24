import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/football_match.dart';
import '../home_palette.dart';

/// Says whether the featured match is live, finished or still to come.
class MatchStatusTag extends StatelessWidget {
  const MatchStatusTag({super.key, required this.match});

  final FootballMatch match;

  @override
  Widget build(BuildContext context) {
    final palette = HomePalette.of(context);
    final (label, background, textColor) = switch (match) {
      LiveMatch(:final minute) => (
          'لايف، الدقيقة $minute',
          AppColors.blue,
          Colors.white,
        ),
      FinishedMatch() => ('انتهت', Colors.white, AppColors.navy),
      UpcomingMatch() => (
          'الماتش الكبير',
          palette.upcomingTag,
          palette.upcomingTagText,
        ),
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
