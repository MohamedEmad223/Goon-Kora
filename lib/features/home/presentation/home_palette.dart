import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Home colors that aren't part of the app's color scheme.
///
/// Dark mode isn't an inverted light mode: the featured card turns yellow.
class HomePalette {
  const HomePalette({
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
    required this.upcomingTag,
    required this.upcomingTagText,
    required this.liveText,
    required this.nav,
    required this.navLine,
    required this.activeNav,
  });

  factory HomePalette.of(BuildContext context) =>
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
  final Color upcomingTag;
  final Color upcomingTagText;
  final Color liveText;
  final Color nav;
  final Color navLine;
  final Color activeNav;

  static const _light = HomePalette(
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
    upcomingTag: AppColors.yellow,
    upcomingTagText: AppColors.navy,
    liveText: AppColors.blue,
    nav: Colors.white,
    navLine: Color(0xFFDDE1EC),
    activeNav: AppColors.blue,
  );

  static const _dark = HomePalette(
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
    upcomingTag: AppColors.navy,
    upcomingTagText: Colors.white,
    liveText: Color(0xFF9DABFF),
    nav: Color(0xFF131A38),
    navLine: AppColors.borderDark,
    activeNav: AppColors.yellow,
  );
}
