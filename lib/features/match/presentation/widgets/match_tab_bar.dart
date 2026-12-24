import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/match_cubit.dart';

class MatchTabBar extends StatelessWidget {
  const MatchTabBar({
    super.key,
    required this.selectedTab,
    required this.onSelected,
  });

  final MatchTab selectedTab;
  final ValueChanged<MatchTab> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: AppPalette.of(context).navLine),
        ),
      ),
      child: Row(
        children: [
          for (final tab in MatchTab.values)
            Expanded(
              child: _Tab(
                label: tab.label,
                isSelected: tab == selectedTab,
                onTap: () => onSelected(tab),
              ),
            ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final accent = AppPalette.of(context).accent;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 52.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 4.r,
                color: accent.withValues(alpha: isSelected ? 1 : 0),
              ),
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: AppStyles.semiBold15.copyWith(
              color: isSelected ? colors.onSurface : colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
