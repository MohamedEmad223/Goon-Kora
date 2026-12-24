import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/ranked_player.dart';
import 'leader_card.dart';
import 'ranked_player_row.dart';

/// The top player on a big card, with the rest in a list below.
class PlayerRanking extends StatelessWidget {
  const PlayerRanking({super.key, required this.players, required this.unit});

  /// Best first.
  final List<RankedPlayer> players;

  /// What is counted, such as "أهداف".
  final String unit;

  @override
  Widget build(BuildContext context) {
    if (players.isEmpty) return const SizedBox.shrink();
    final leader = players.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14.r,
      children: [
        LeaderCard(player: leader, unit: unit),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 4.r),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            children: [
              for (final player in players.skip(1))
                RankedPlayerRow(player: player, highestCount: leader.count),
            ],
          ),
        ),
      ],
    );
  }
}
