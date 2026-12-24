import 'package:flutter_svg/flutter_svg.dart';

class AppAssets {
  AppAssets._();

  /// The whole logo, for yellow backgrounds.
  static const String logo = 'assets/images/logo_light.svg';

  /// The logo in two parts, for animating the ball.
  static const String logoLetter = 'assets/images/logo_letter.svg';
  static const String logoBall = 'assets/images/logo_ball.svg';

  static const String wordmark = 'assets/images/wordmark.svg';
  static const String tagline = 'assets/images/tagline.svg';
  static const String ball = 'assets/images/ball.svg';

  // Bottom navigation icons.
  static const String navMatches = 'assets/images/nav_matches.svg';
  static const String navTable = 'assets/images/nav_table.svg';
  static const String navPredictions = 'assets/images/nav_predictions.svg';

  static const String back = 'assets/images/back.svg';
  static const String bellOn = 'assets/images/bell_on.svg';
  static const String bellOff = 'assets/images/bell_off.svg';
  static const String plus = 'assets/images/plus.svg';
  static const String minus = 'assets/images/minus.svg';

  // Match events.
  static const String eventGoal = 'assets/images/event_goal.svg';
  static const String eventCard = 'assets/images/event_card.svg';
  static const String eventSubstitution =
      'assets/images/event_substitution.svg';

  /// Loads the artwork ahead of time so it doesn't pop in after launch.
  static Future<void> precacheSvgs() async {
    await Future.wait([
      for (final asset in [
        logo,
        logoLetter,
        logoBall,
        wordmark,
        tagline,
        ball,
        navMatches,
        navTable,
        navPredictions,
        back,
        bellOn,
        bellOff,
        plus,
        minus,
        eventGoal,
        eventCard,
        eventSubstitution,
      ])
        _precache(SvgAssetLoader(asset)),
    ]);
  }

  static Future<void> _precache(SvgAssetLoader loader) => svg.cache
      .putIfAbsent(loader.cacheKey(null), () => loader.loadBytes(null));
}
