part of 'predictions_cubit.dart';

class PredictionsState {
  const PredictionsState({
    required this.predictions,
    required this.friends,
    required this.isSaved,
  });

  final List<Prediction> predictions;

  /// Best first.
  final List<FriendScore> friends;

  /// False when a score has changed since the last save.
  final bool isSaved;

  PredictionsState copyWith({List<Prediction>? predictions, bool? isSaved}) {
    return PredictionsState(
      predictions: predictions ?? this.predictions,
      friends: friends,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
