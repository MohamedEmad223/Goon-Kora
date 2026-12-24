import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/day_matches.dart';
import '../home_palette.dart';
import 'day_tab.dart';

/// The app name, the current round and the day picker.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.round,
    required this.selectedDay,
    required this.onDaySelected,
  });

  final String round;
  final MatchDay selectedDay;
  final ValueChanged<MatchDay> onDaySelected;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: HomePalette.of(context).header,
      child: SafeArea(
        bottom: false,
        minimum: EdgeInsets.only(top: 22.r),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.r, 0, 20.r, 16.r),
          child: Column(
            children: [
              _TitleRow(round: round),
              SizedBox(height: 12.r),
              Row(
                spacing: 8.r,
                children: [
                  for (final day in MatchDay.values)
                    Expanded(
                      child: DayTab(
                        label: day.label,
                        isSelected: day == selectedDay,
                        onTap: () => onDaySelected(day),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.round});

  final String round;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'جووون',
          style: AppStyles.display(46, lineHeight: 50)
              .copyWith(color: HomePalette.of(context).headerTitle),
        ),
        SizedBox(width: 12.r),
        Expanded(
          child: Text(
            round,
            textAlign: TextAlign.end,
            style: AppStyles.medium14
                .copyWith(color: Theme.of(context).colorScheme.onSurface),
          ),
        ),
      ],
    );
  }
}
