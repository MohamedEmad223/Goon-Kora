/// One statistic compared between the two teams, such as shots.
class MatchStat {
  const MatchStat({
    required this.label,
    required this.home,
    required this.away,
  });

  final String label;
  final int home;
  final int away;
}
