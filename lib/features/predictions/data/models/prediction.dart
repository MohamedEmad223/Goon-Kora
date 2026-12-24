import 'package:goon_kora/core/models/football_match.dart';

/// The user's guess at the score of a match.
class Prediction {
  const Prediction({
    required this.match,
    required this.dayLabel,
    required this.homeScore,
    required this.awayScore,
  });

  final UpcomingMatch match;

  /// The day of the match, such as "بكرة".
  final String dayLabel;
  final int homeScore;
  final int awayScore;

  static const int maxScore = 15;

  /// Scores outside 0 to [maxScore] are brought back into range.
  Prediction copyWith({int? homeScore, int? awayScore}) {
    return Prediction(
      match: match,
      dayLabel: dayLabel,
      homeScore: (homeScore ?? this.homeScore).clamp(0, maxScore),
      awayScore: (awayScore ?? this.awayScore).clamp(0, maxScore),
    );
  }
}
