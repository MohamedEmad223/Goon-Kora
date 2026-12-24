import 'lineup_player.dart';
import 'match_event.dart';
import 'match_stat.dart';

/// What the match page shows below the score. Any part can be missing.
class MatchDetails {
  const MatchDetails({
    this.events = const [],
    this.stats = const [],
    this.homeLineup = const [],
    this.awayLineup = const [],
  });

  /// Newest first.
  final List<MatchEvent> events;
  final List<MatchStat> stats;
  final List<LineupPlayer> homeLineup;
  final List<LineupPlayer> awayLineup;

  List<LineupPlayer> lineup(TeamSide side) => switch (side) {
        TeamSide.home => homeLineup,
        TeamSide.away => awayLineup,
      };

  /// The side's goals, oldest first.
  List<GoalEvent> goals(TeamSide side) => events.reversed
      .whereType<GoalEvent>()
      .where((goal) => goal.side == side)
      .toList();
}
