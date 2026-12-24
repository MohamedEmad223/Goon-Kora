part of 'onboarding_cubit.dart';

class OnboardingState {
  const OnboardingState({
    required this.teams,
    required this.selectedTeam,
    this.pageIndex = 0,
    this.isDone = false,
  });

  final List<Team> teams;
  final Team selectedTeam;
  final int pageIndex;

  /// True once the user has finished or skipped.
  final bool isDone;

  OnboardingState copyWith({
    Team? selectedTeam,
    int? pageIndex,
    bool? isDone,
  }) {
    return OnboardingState(
      teams: teams,
      selectedTeam: selectedTeam ?? this.selectedTeam,
      pageIndex: pageIndex ?? this.pageIndex,
      isDone: isDone ?? this.isDone,
    );
  }
}
