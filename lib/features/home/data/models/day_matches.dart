import 'package:goon_kora/core/models/football_match.dart';

enum MatchDay {
  yesterday('امبارح'),
  today('النهارده'),
  tomorrow('بكرة');

  const MatchDay(this.label);

  final String label;
}

/// One day's matches: a big one and the rest.
class DayMatches {
  const DayMatches({required this.featured, required this.others});

  final FeaturedMatch featured;
  final List<FootballMatch> others;
}

/// The day's big match, with the extra text its card shows.
class FeaturedMatch {
  const FeaturedMatch({
    required this.match,
    required this.caption,
    required this.note,
  });

  final FootballMatch match;

  /// Usually the stadium.
  final String caption;

  /// One line about the match, such as the last goal.
  final String note;
}
