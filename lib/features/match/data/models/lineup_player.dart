class LineupPlayer {
  const LineupPlayer({
    required this.number,
    required this.name,
    required this.x,
    required this.y,
  });

  final int number;
  final String name;

  /// Place on the pitch, from 0 to 1. The team attacks towards the top, so its
  /// goalkeeper has the largest [y].
  final double x;
  final double y;
}
