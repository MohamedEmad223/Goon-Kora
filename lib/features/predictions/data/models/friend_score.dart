/// A row in the friends ranking.
class FriendScore {
  const FriendScore({
    required this.rank,
    required this.name,
    required this.points,
    this.isUser = false,
  });

  final int rank;
  final String name;
  final int points;

  /// Whether this is the user's own row.
  final bool isUser;
}
