import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_stat.dart';
import '../match_palette.dart';

/// Both teams' numbers with a bar split between them.
class StatRow extends StatelessWidget {
  const StatRow({super.key, required this.stat});

  final MatchStat stat;

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    final numberStyle =
        AppStyles.display(24, lineHeight: 28).copyWith(color: textColor);

    return Column(
      spacing: 5.r,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${stat.home}', style: numberStyle),
            Text(
              stat.label,
              style: AppStyles.medium14.copyWith(color: textColor),
            ),
            Text('${stat.away}', style: numberStyle),
          ],
        ),
        Row(
          spacing: 4.r,
          children: [
            _bar(stat.home, AppPalette.of(context).bar),
            _bar(stat.away, MatchPalette.awayBar),
          ],
        ),
      ],
    );
  }

  Widget _bar(int value, Color color) => Expanded(
        flex: value,
        child: Container(
          height: 10.r,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3.r),
          ),
        ),
      );
}
