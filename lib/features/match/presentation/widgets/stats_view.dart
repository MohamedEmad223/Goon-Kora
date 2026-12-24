import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_stat.dart';
import 'empty_details.dart';
import 'stat_row.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key, required this.stats});

  final List<MatchStat> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) return const EmptyDetails('لسه مفيش إحصائيات');

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 18.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        spacing: 15.r,
        children: [for (final stat in stats) StatRow(stat: stat)],
      ),
    );
  }
}
