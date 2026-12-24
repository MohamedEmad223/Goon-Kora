import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/ranked_player.dart';
import 'count_bar.dart';

class RankedPlayerRow extends StatelessWidget {
  const RankedPlayerRow({
    super.key,
    required this.player,
    required this.highestCount,
  });

  final RankedPlayer player;

  /// The leader's count, which fills the whole bar.
  final int highestCount;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: 64.r),
      child: Row(
        spacing: 8.r,
        children: [
          _number(
            '${player.rank}',
            AppStyles.display(22, lineHeight: 28).copyWith(color: color),
            AlignmentDirectional.centerStart,
          ),
          Expanded(child: _PlayerName(player: player)),
          CountBar(fraction: player.count / highestCount),
          _number(
            '${player.count}',
            AppStyles.display(28, lineHeight: 35).copyWith(color: color),
            AlignmentDirectional.centerEnd,
          ),
        ],
      ),
    );
  }

  Widget _number(String text, TextStyle style, AlignmentGeometry alignment) =>
      SizedBox(
        width: 28.r,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: alignment,
          child: Text(text, style: style),
        ),
      );
}

class _PlayerName extends StatelessWidget {
  const _PlayerName({required this.player});

  final RankedPlayer player;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          player.name,
          style: AppStyles.semiBold15
              .copyWith(color: colors.onSurface, height: 22 / 15),
        ),
        Text(
          player.team.name,
          style: AppStyles.regular12
              .copyWith(color: colors.onSurfaceVariant, height: 18 / 12),
        ),
      ],
    );
  }
}
