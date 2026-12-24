import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Colors that aren't part of the app's color scheme.
///
/// Dark mode isn't an inverted light mode: the featured card turns yellow.
class AppPalette {
  const AppPalette({
    required this.header,
    required this.headerTitle,
    required this.tab,
    required this.tabText,
    required this.activeTab,
    required this.activeTabText,
    required this.featured,
    required this.featuredText,
    required this.featuredCaption,
    required this.featuredScore,
    required this.featuredLine,
    required this.link,
    required this.bar,
    required this.nav,
    required this.navLine,
    required this.accent,
  });

  factory AppPalette.of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? _dark : _light;

  final Color header;
  final Color headerTitle;
  final Color tab;
  final Color tabText;
  final Color activeTab;
  final Color activeTabText;
  final Color featured;
  final Color featuredText;
  final Color featuredCaption;
  final Color featuredScore;
  final Color featuredLine;

  /// Text buttons, icons and live matches.
  final Color link;

  /// Filled part of charts.
  final Color bar;
  final Color nav;
  final Color navLine;

  /// The selected tab.
  final Color accent;

  static const _light = AppPalette(
    header: AppColors.yellow,
    headerTitle: AppColors.navy,
    tab: Color(0xFFFFDD80),
    tabText: AppColors.navy,
    activeTab: AppColors.navy,
    activeTabText: Colors.white,
    featured: AppColors.navy,
    featuredText: Colors.white,
    featuredCaption: Color(0xFFC3CAE6),
    featuredScore: AppColors.yellow,
    featuredLine: Color(0xFF35406E),
    link: AppColors.blue,
    bar: AppColors.blue,
    nav: Colors.white,
    navLine: Color(0xFFDDE1EC),
    accent: AppColors.blue,
  );

  static const _dark = AppPalette(
    header: AppColors.navyDeep,
    headerTitle: AppColors.yellow,
    tab: Color(0xFF1E2853),
    tabText: AppColors.offWhite,
    activeTab: AppColors.yellow,
    activeTabText: AppColors.navy,
    featured: AppColors.yellow,
    featuredText: AppColors.navy,
    featuredCaption: AppColors.navy,
    featuredScore: AppColors.navy,
    featuredLine: Color(0xFFC48F00),
    link: Color(0xFF9DABFF),
    bar: Color(0xFF5B7BFF),
    nav: Color(0xFF131A38),
    navLine: AppColors.borderDark,
    accent: AppColors.yellow,
  );
}
