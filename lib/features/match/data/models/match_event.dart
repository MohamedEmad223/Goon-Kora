/// Which of a match's two teams something belongs to.
enum TeamSide { home, away }

/// Something that happened during a match.
sealed class MatchEvent {
  const MatchEvent({required this.minute, required this.side});

  final int minute;
  final TeamSide side;
}

final class GoalEvent extends MatchEvent {
  const GoalEvent({
    required super.minute,
    required super.side,
    required this.scorer,
    this.assist,
  });

  final String scorer;
  final String? assist;
}

final class SubstitutionEvent extends MatchEvent {
  const SubstitutionEvent({
    required super.minute,
    required super.side,
    required this.playerIn,
    required this.playerOut,
  });

  final String playerIn;
  final String playerOut;
}

final class YellowCardEvent extends MatchEvent {
  const YellowCardEvent({
    required super.minute,
    required super.side,
    required this.player,
  });

  final String player;
}
