import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/standing.dart';
import 'standings_columns.dart';
import 'standings_row.dart';

class StandingsTable extends StatelessWidget {
  const StandingsTable({super.key, required this.standings});

  final List<Standing> standings;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          const _TitlesRow(),
          for (final standing in standings) ...[
            Divider(height: 1, thickness: 1, color: colors.outline),
            StandingsRow(standing: standing),
          ],
        ],
      ),
    );
  }
}

class _TitlesRow extends StatelessWidget {
  const _TitlesRow();

  @override
  Widget build(BuildContext context) {
    final style = AppStyles.medium12
        .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);

    return StandingsColumns(
      minHeight: 38.r,
      rank: const SizedBox.shrink(),
      team: Text('الفريق', style: style),
      played: Text('لعب', style: style),
      goalDifference: Text('الفرق', style: style),
      points: Text('نقط', style: style),
    );
  }
}
