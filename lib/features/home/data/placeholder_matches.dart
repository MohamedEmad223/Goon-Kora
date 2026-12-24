import 'package:goon_kora/core/data/placeholder_teams.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:material_ui/material_ui.dart';

import 'models/day_matches.dart';

// TODO: Replace with real matches from the server before release. These are the
// made-up matches from the design.
const String placeholderRound = 'الدوري، الجولة 10';

final Map<MatchDay, DayMatches> placeholderMatches = {
  MatchDay.yesterday: DayMatches(
    featured: FeaturedMatch(
      match: _finished('upper_egypt', 'canal', 3, 2),
      caption: 'ماتش اليوم',
      note: 'هدف الفوز في الدقيقة 90+4',
    ),
    others: [
      _finished('giza', 'mahalla', 1, 1),
      _finished('mansoura', 'port_said', 2, 0),
      _finished('aswan', 'damietta', 1, 0),
      _finished('alexandria', 'mahalla', 2, 2),
    ],
  ),
  MatchDay.today: DayMatches(
    featured: FeaturedMatch(
      match: _live('delta', 'alexandria', 2, 1, minute: 67),
      caption: 'ستاد الدلتا',
      note: 'آخر جول: علي رمزي 63، أسيست كريم الشامي',
    ),
    others: [
      _live('upper_egypt', 'giza', 0, 0, minute: 24),
      _finished('canal', 'mansoura', 2, 1),
      _upcoming('mahalla', 'aswan', 20, 0),
      _upcoming('port_said', 'damietta', 21, 30),
    ],
  ),
  MatchDay.tomorrow: DayMatches(
    featured: FeaturedMatch(
      match: _upcoming('upper_egypt', 'delta', 20, 0),
      caption: 'ستاد الصعيد',
      note: 'الأول ضد التاني، وبينهم نقطتين بس',
    ),
    others: [
      _upcoming('alexandria', 'giza', 17, 0),
      _upcoming('mansoura', 'mahalla', 17, 0),
      _upcoming('aswan', 'canal', 18, 30),
      _upcoming('damietta', 'port_said', 21, 30),
    ],
  ),
};

FootballMatch _finished(String home, String away, int homeScore, int awayScore) =>
    FinishedMatch(
      id: '$home-$away',
      home: placeholderTeam(home),
      away: placeholderTeam(away),
      homeScore: homeScore,
      awayScore: awayScore,
    );

FootballMatch _live(
  String home,
  String away,
  int homeScore,
  int awayScore, {
  required int minute,
}) =>
    LiveMatch(
      id: '$home-$away',
      home: placeholderTeam(home),
      away: placeholderTeam(away),
      homeScore: homeScore,
      awayScore: awayScore,
      minute: minute,
    );

FootballMatch _upcoming(String home, String away, int hour, int minute) =>
    UpcomingMatch(
      id: '$home-$away',
      home: placeholderTeam(home),
      away: placeholderTeam(away),
      kickoff: TimeOfDay(hour: hour, minute: minute),
    );
