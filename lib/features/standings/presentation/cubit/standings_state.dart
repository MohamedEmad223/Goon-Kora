part of 'standings_cubit.dart';

enum StandingsTab {
  standings('الترتيب'),
  scorers('الهدافين'),
  assists('الأسيست');

  const StandingsTab(this.label);

  final String label;
}

class StandingsState {
  const StandingsState({
    required this.standings,
    required this.scorers,
    required this.assisters,
    this.tab = StandingsTab.standings,
  });

  final List<Standing> standings;

  /// Best first.
  final List<RankedPlayer> scorers;
  final List<RankedPlayer> assisters;
  final StandingsTab tab;

  StandingsState copyWith({StandingsTab? tab}) {
    return StandingsState(
      standings: standings,
      scorers: scorers,
      assisters: assisters,
      tab: tab ?? this.tab,
    );
  }
}
