import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../home_tab.dart';
import 'home_nav_item.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final HomeTab selectedTab;
  final ValueChanged<HomeTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.nav,
        border: Border(top: BorderSide(color: palette.navLine)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (final tab in HomeTab.values)
              Expanded(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: 76.r),
                  child: HomeNavItem(
                    tab: tab,
                    isSelected: tab == selectedTab,
                    onTap: () => onTabSelected(tab),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
