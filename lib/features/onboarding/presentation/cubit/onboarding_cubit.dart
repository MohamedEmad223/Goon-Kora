import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goon_kora/core/data/placeholder_teams.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/models/team.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._cacheHelper)
      : super(OnboardingState(
          teams: placeholderTeams,
          selectedTeam: placeholderTeams.first,
        ));

  final CacheHelper _cacheHelper;

  void changePage(int index) => emit(state.copyWith(pageIndex: index));

  void selectTeam(Team team) => emit(state.copyWith(selectedTeam: team));

  /// Saves the chosen team and closes onboarding for good.
  Future<void> finish() async {
    await _cacheHelper.saveData(
      key: AppConstants.favoriteTeamId,
      value: state.selectedTeam.id,
    );
    await _close();
  }

  /// Closes onboarding for good without choosing a team.
  Future<void> skip() => _close();

  Future<void> _close() async {
    await _cacheHelper.saveData(key: AppConstants.onboardingDone, value: true);
    if (!isClosed) emit(state.copyWith(isDone: true));
  }
}
