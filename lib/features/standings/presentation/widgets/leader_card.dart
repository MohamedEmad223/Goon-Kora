import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/ranked_player.dart';

class LeaderCard extends StatelessWidget {
  const LeaderCard({super.key, required this.player, required this.unit});

  final RankedPlayer player;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.r, vertical: 18.r),
      decoration: BoxDecoration(
        color: palette.featured,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        spacing: 12.r,
        children: [
          Expanded(child: _LeaderText(player: player, unit: unit)),
          Text(
            '${player.count}',
            style: AppStyles.display(112, lineHeight: 112)
                .copyWith(color: palette.featuredScore),
          ),
        ],
      ),
    );
  }
}

class _LeaderText extends StatelessWidget {
  const _LeaderText({required this.player, required this.unit});

  final RankedPlayer player;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2.r,
      children: [
        Text(
          player.team.name,
          style: AppStyles.regular14.copyWith(color: palette.featuredCaption),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            player.name,
            style: AppStyles.display(36, lineHeight: 44)
                .copyWith(color: palette.featuredText),
          ),
        ),
        Text(
          '$unit في ${player.matchesPlayed} ماتشات',
          style: AppStyles.regular14.copyWith(color: palette.featuredText),
        ),
      ],
    );
  }
}
