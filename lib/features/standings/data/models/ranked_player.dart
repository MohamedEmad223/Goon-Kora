import 'package:goon_kora/core/models/team.dart';

/// A player's place among the top scorers or assisters.
class RankedPlayer {
  const RankedPlayer({
    required this.rank,
    required this.name,
    required this.team,
    required this.matchesPlayed,
    required this.count,
  });

  final int rank;
  final String name;
  final Team team;
  final int matchesPlayed;

  /// Goals or assists.
  final int count;
}
