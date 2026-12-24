part of 'matches_cubit.dart';

class MatchesState {
  const MatchesState({
    required this.round,
    required this.matchesByDay,
    this.selectedDay = MatchDay.today,
  });

  /// The league and round, such as "الدوري، الجولة 10".
  final String round;
  final Map<MatchDay, DayMatches> matchesByDay;
  final MatchDay selectedDay;

  DayMatches get selectedMatches => matchesByDay[selectedDay]!;

  MatchesState copyWith({MatchDay? selectedDay}) {
    return MatchesState(
      round: round,
      matchesByDay: matchesByDay,
      selectedDay: selectedDay ?? this.selectedDay,
    );
  }
}
