import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/core/models/football_match.dart';

import '../../data/models/match_details.dart';
import '../../data/models/match_event.dart';
import '../../data/placeholder_match_details.dart';

part 'match_state.dart';

class MatchCubit extends Cubit<MatchState> {
  MatchCubit(this._cacheHelper, FootballMatch match)
      : super(MatchState(
          match: match,
          details: placeholderMatchDetails(match.id),
          alertsOn: _cacheHelper.getData(key: _alertsKey(match)) ?? true,
        ));

  final CacheHelper _cacheHelper;

  static String _alertsKey(FootballMatch match) =>
      '${AppConstants.matchAlertsPrefix}${match.id}';

  void selectTab(MatchTab tab) => emit(state.copyWith(tab: tab));

  void selectLineup(TeamSide side) => emit(state.copyWith(lineupSide: side));

  /// Turns this match's alerts on or off and remembers the choice.
  // TODO: Subscribe to the match's notifications once the server sends them.
  Future<void> toggleAlerts() async {
    final alertsOn = !state.alertsOn;
    emit(state.copyWith(alertsOn: alertsOn));
    await _cacheHelper.saveData(key: _alertsKey(state.match), value: alertsOn);
  }
}
