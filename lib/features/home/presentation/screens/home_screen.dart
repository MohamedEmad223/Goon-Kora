import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../home_tab.dart';
import '../widgets/coming_soon_view.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/matches_view.dart';

/// The app's main screen: one view per bottom navigation tab.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeTab _tab = HomeTab.matches;

  void _selectTab(HomeTab tab) => setState(() => _tab = tab);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Scaffold(
          body: switch (_tab) {
            HomeTab.matches => const MatchesView(),
            // TODO: Replace with the table and predictions views.
            HomeTab.table || HomeTab.predictions => const ComingSoonView(),
          },
          bottomNavigationBar: HomeBottomNav(
            selectedTab: _tab,
            onTabSelected: _selectTab,
          ),
        ),
      ),
    );
  }
}
