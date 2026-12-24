import 'package:goon_kora/core/helpers/app_assets.dart';

/// The tabs of the bottom navigation, from right to left.
enum HomeTab {
  matches('الماتشات', AppAssets.navMatches),
  table('الترتيب', AppAssets.navTable),
  predictions('التوقعات', AppAssets.navPredictions);

  const HomeTab(this.label, this.icon);

  final String label;
  final String icon;
}
