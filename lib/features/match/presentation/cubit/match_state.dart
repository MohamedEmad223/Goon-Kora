part of 'match_cubit.dart';

enum MatchTab {
  events('الأحداث'),
  stats('الإحصائيات'),
  lineup('التشكيل');

  const MatchTab(this.label);

  final String label;
}

class MatchState {
  const MatchState({
    required this.match,
    required this.details,
    required this.alertsOn,
    this.tab = MatchTab.events,
    this.lineupSide = TeamSide.home,
  });

  final FootballMatch match;
  final MatchDetails details;
  final bool alertsOn;
  final MatchTab tab;

  /// The team whose lineup is showing.
  final TeamSide lineupSide;

  MatchState copyWith({
    bool? alertsOn,
    MatchTab? tab,
    TeamSide? lineupSide,
  }) {
    return MatchState(
      match: match,
      details: details,
      alertsOn: alertsOn ?? this.alertsOn,
      tab: tab ?? this.tab,
      lineupSide: lineupSide ?? this.lineupSide,
    );
  }
}
