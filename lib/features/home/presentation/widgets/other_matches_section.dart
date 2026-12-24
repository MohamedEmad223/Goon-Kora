import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import 'match_row.dart';

/// The day's matches other than the featured one.
class OtherMatchesSection extends StatelessWidget {
  const OtherMatchesSection({
    super.key,
    required this.matches,
    required this.onMatchTap,
  });

  final List<FootballMatch> matches;
  final ValueChanged<FootballMatch> onMatchTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'باقي الماتشات',
          style: AppStyles.display(24, lineHeight: 30)
              .copyWith(color: colors.onSurface),
        ),
        SizedBox(height: 8.r),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.r, vertical: 4.r),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            children: [
              for (final (index, match) in matches.indexed) ...[
                if (index > 0)
                  Divider(height: 1, thickness: 1, color: colors.outline),
                MatchRow(match: match, onTap: () => onMatchTap(match)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
