import 'package:goon_kora/core/data/placeholder_teams.dart';

import 'models/ranked_player.dart';
import 'models/standing.dart';

// TODO: Replace with real standings from the server before release. These are
// the made-up numbers from the design.
const int _matchesPlayed = 9;

final List<Standing> placeholderStandings = [
  for (final (index, (teamId, goalDifference, points)) in const [
    ('delta', 14, 22),
    ('upper_egypt', 11, 20),
    ('alexandria', 6, 17),
    ('giza', 5, 16),
    ('canal', 2, 14),
    ('mahalla', -1, 11),
    ('mansoura', -4, 9),
    ('aswan', -7, 8),
    ('port_said', -10, 5),
    ('damietta', -16, 2),
  ].indexed)
    Standing(
      rank: index + 1,
      team: placeholderTeam(teamId),
      played: _matchesPlayed,
      goalDifference: goalDifference,
      points: points,
    ),
];

final List<RankedPlayer> placeholderScorers = _ranking(const [
  ('كريم الشامي', 'delta', 8),
  ('مروان عادل', 'alexandria', 7),
  ('ياسين الكومي', 'upper_egypt', 6),
  ('عمرو شاهين', 'giza', 5),
  ('هاني الصاوي', 'canal', 5),
  ('باسم رفعت', 'mahalla', 4),
]);

final List<RankedPlayer> placeholderAssisters = _ranking(const [
  ('سيف الجندي', 'alexandria', 6),
  ('يوسف حمدي', 'delta', 5),
  ('كريم الشامي', 'delta', 4),
  ('مازن عطية', 'upper_egypt', 4),
  ('نور الحسيني', 'giza', 3),
  ('رامي سعد', 'canal', 3),
]);

List<RankedPlayer> _ranking(List<(String, String, int)> players) => [
      for (final (index, (name, teamId, count)) in players.indexed)
        RankedPlayer(
          rank: index + 1,
          name: name,
          team: placeholderTeam(teamId),
          matchesPlayed: _matchesPlayed,
          count: count,
        ),
    ];
