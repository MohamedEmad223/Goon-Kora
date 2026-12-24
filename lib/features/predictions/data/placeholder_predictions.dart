import 'package:goon_kora/core/data/placeholder_teams.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:material_ui/material_ui.dart';

import 'models/friend_score.dart';
import 'models/prediction.dart';

// TODO: Replace with real matches and friends from the server before release.
// These are made up, from the design.
final List<Prediction> placeholderPredictions = [
  _prediction('upper_egypt', 'delta', hour: 20, homeScore: 1, awayScore: 2),
  _prediction('alexandria', 'giza', hour: 17, homeScore: 2, awayScore: 0),
];

const List<FriendScore> placeholderFriends = [
  FriendScore(rank: 1, name: 'مصطفى', points: 31),
  FriendScore(rank: 2, name: 'إنت', points: 28, isUser: true),
  FriendScore(rank: 3, name: 'نادين', points: 26),
  FriendScore(rank: 4, name: 'شادي', points: 19),
];

Prediction _prediction(
  String home,
  String away, {
  required int hour,
  required int homeScore,
  required int awayScore,
}) =>
    Prediction(
      match: UpcomingMatch(
        id: '$home-$away',
        home: placeholderTeam(home),
        away: placeholderTeam(away),
        kickoff: TimeOfDay(hour: hour, minute: 0),
      ),
      dayLabel: 'بكرة',
      homeScore: homeScore,
      awayScore: awayScore,
    );
