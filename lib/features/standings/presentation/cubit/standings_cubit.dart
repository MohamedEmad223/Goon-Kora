import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/ranked_player.dart';
import '../../data/models/standing.dart';
import '../../data/placeholder_standings.dart';

part 'standings_state.dart';

class StandingsCubit extends Cubit<StandingsState> {
  StandingsCubit()
      : super(StandingsState(
          standings: placeholderStandings,
          scorers: placeholderScorers,
          assisters: placeholderAssisters,
        ));

  void selectTab(StandingsTab tab) => emit(state.copyWith(tab: tab));
}
