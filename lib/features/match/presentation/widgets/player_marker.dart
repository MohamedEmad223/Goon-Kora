import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/lineup_player.dart';
import '../../data/models/match_event.dart';
import '../match_palette.dart';

/// A player's number in a circle with their name below.
class PlayerMarker extends StatelessWidget {
  const PlayerMarker({super.key, required this.player, required this.side});

  final LineupPlayer player;
  final TeamSide side;

  static double get width => 80.r;
  static double get circleSize => 38.r;

  @override
  Widget build(BuildContext context) {
    final (background, textColor) = switch (side) {
      TeamSide.home => (MatchPalette.homePlayer, MatchPalette.homePlayerText),
      TeamSide.away => (MatchPalette.awayPlayer, MatchPalette.awayPlayerText),
    };

    return SizedBox(
      width: width,
      child: Column(
        spacing: 2.r,
        children: [
          Container(
            width: circleSize,
            height: circleSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: background, shape: BoxShape.circle),
            child: Text(
              '${player.number}',
              style: AppStyles.display(20, lineHeight: 25)
                  .copyWith(color: textColor),
            ),
          ),
          Text(
            player.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.semiBold12
                .copyWith(color: Colors.white, height: 18 / 12),
          ),
        ],
      ),
    );
  }
}
