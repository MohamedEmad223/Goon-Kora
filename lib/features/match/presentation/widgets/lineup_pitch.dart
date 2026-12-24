import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/lineup_player.dart';
import '../../data/models/match_event.dart';
import '../match_palette.dart';
import 'pitch_painter.dart';
import 'player_marker.dart';

class LineupPitch extends StatelessWidget {
  const LineupPitch({super.key, required this.players, required this.side});

  final List<LineupPlayer> players;
  final TeamSide side;

  @override
  Widget build(BuildContext context) {
    final palette = MatchPalette.of(context);
    final height = 410.r;

    return Container(
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.pitch,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: CustomPaint(
        painter: PitchPainter(palette.pitchLine),
        child: LayoutBuilder(
          builder: (context, constraints) => Stack(
            children: [
              for (final player in players)
                Positioned(
                  left: player.x * constraints.maxWidth - PlayerMarker.width / 2,
                  top: player.y * height - PlayerMarker.circleSize / 2,
                  child: PlayerMarker(player: player, side: side),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
