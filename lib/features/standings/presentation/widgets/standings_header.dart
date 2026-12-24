import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/pill_tabs.dart';
import 'package:goon_kora/core/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/standings_cubit.dart';

class StandingsHeader extends StatelessWidget {
  const StandingsHeader({
    super.key,
    required this.selectedTab,
    required this.onSelected,
  });

  final StandingsTab selectedTab;
  final ValueChanged<StandingsTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return ScreenHeader(
      color: palette.header,
      padding: EdgeInsets.fromLTRB(20.r, 22.r, 20.r, 16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12.r,
        children: [
          Text(
            'مين الأول؟',
            style: AppStyles.display(46, lineHeight: 50)
                .copyWith(color: palette.headerTitle),
          ),
          PillTabs(
            labels: [for (final tab in StandingsTab.values) tab.label],
            selectedIndex: selectedTab.index,
            onSelected: (index) => onSelected(StandingsTab.values[index]),
          ),
        ],
      ),
    );
  }
}
