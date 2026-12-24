import 'package:goon_kora/core/models/team.dart';

/// A team's place in the league table.
class Standing {
  const Standing({
    required this.rank,
    required this.team,
    required this.played,
    required this.goalDifference,
    required this.points,
  });

  final int rank;
  final Team team;
  final int played;
  final int goalDifference;
  final int points;
}
