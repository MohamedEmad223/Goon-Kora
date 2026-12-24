import 'package:goon_kora/core/models/team.dart';
import 'package:material_ui/material_ui.dart';

/// A match that is upcoming, live or finished.
sealed class FootballMatch {
  const FootballMatch({required this.home, required this.away});

  final Team home;
  final Team away;
}

final class UpcomingMatch extends FootballMatch {
  const UpcomingMatch({
    required super.home,
    required super.away,
    required this.kickoff,
  });

  final TimeOfDay kickoff;
}

/// A match with a score.
sealed class StartedMatch extends FootballMatch {
  const StartedMatch({
    required super.home,
    required super.away,
    required this.homeScore,
    required this.awayScore,
  });

  final int homeScore;
  final int awayScore;
}

final class LiveMatch extends StartedMatch {
  const LiveMatch({
    required super.home,
    required super.away,
    required super.homeScore,
    required super.awayScore,
    required this.minute,
  });

  final int minute;
}

final class FinishedMatch extends StartedMatch {
  const FinishedMatch({
    required super.home,
    required super.away,
    required super.homeScore,
    required super.awayScore,
  });
}
