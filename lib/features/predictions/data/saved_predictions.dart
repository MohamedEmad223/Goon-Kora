import 'dart:convert';

import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';

import 'models/prediction.dart';

/// Keeps the user's predictions on the device.
class SavedPredictions {
  const SavedPredictions(this._cacheHelper);

  final CacheHelper _cacheHelper;

  /// The saved scores by match id, each as a home and away pair.
  Map<String, dynamic> _read() {
    final saved = _cacheHelper.getDataString(key: AppConstants.predictions);
    return saved == null ? {} : jsonDecode(saved) as Map<String, dynamic>;
  }

  bool containsAll(List<Prediction> predictions) {
    final saved = _read();
    return predictions.every((item) => saved.containsKey(item.match.id));
  }

  /// Returns [predictions] with the saved scores filled in.
  List<Prediction> applyTo(List<Prediction> predictions) {
    final saved = _read();
    return [
      for (final prediction in predictions)
        switch (saved[prediction.match.id]) {
          [final int home, final int away] =>
            prediction.copyWith(homeScore: home, awayScore: away),
          _ => prediction,
        },
    ];
  }

  Future<void> save(List<Prediction> predictions) async {
    await _cacheHelper.saveData(
      key: AppConstants.predictions,
      value: jsonEncode({
        ..._read(),
        for (final prediction in predictions)
          prediction.match.id: [prediction.homeScore, prediction.awayScore],
      }),
    );
  }
}
