import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/day_matches.dart';
import '../../data/placeholder_matches.dart';

part 'matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  MatchesCubit()
      : super(MatchesState(
          round: placeholderRound,
          matchesByDay: placeholderMatches,
        ));

  void selectDay(MatchDay day) => emit(state.copyWith(selectedDay: day));
}
