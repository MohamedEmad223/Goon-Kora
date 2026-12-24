import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/friend_score.dart';
import '../../data/models/prediction.dart';
import '../../data/placeholder_predictions.dart';
import '../../data/saved_predictions.dart';

part 'predictions_state.dart';

class PredictionsCubit extends Cubit<PredictionsState> {
  PredictionsCubit(this._savedPredictions)
      : super(PredictionsState(
          predictions: _savedPredictions.applyTo(placeholderPredictions),
          friends: placeholderFriends,
          isSaved: _savedPredictions.containsAll(placeholderPredictions),
        ));

  final SavedPredictions _savedPredictions;

  void changeHomeScore(Prediction prediction, int change) => _replace(
        prediction,
        prediction.copyWith(homeScore: prediction.homeScore + change),
      );

  void changeAwayScore(Prediction prediction, int change) => _replace(
        prediction,
        prediction.copyWith(awayScore: prediction.awayScore + change),
      );

  // TODO: Send the predictions to the server once it accepts them.
  Future<void> save() async {
    final predictions = state.predictions;
    await _savedPredictions.save(predictions);
    // The user may have changed a score in the meantime.
    if (!isClosed && identical(predictions, state.predictions)) {
      emit(state.copyWith(isSaved: true));
    }
  }

  void _replace(Prediction oldPrediction, Prediction newPrediction) {
    emit(state.copyWith(
      isSaved: false,
      predictions: [
        for (final prediction in state.predictions)
          prediction == oldPrediction ? newPrediction : prediction,
      ],
    ));
  }
}
