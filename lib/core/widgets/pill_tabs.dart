import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Equal-width rounded tabs, one of which is selected.
class PillTabs extends StatelessWidget {
  const PillTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.idleColor,
    this.textStyle,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// Background of the other tabs. Defaults to the header's tab color.
  final Color? idleColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.r,
      children: [
        for (final (index, label) in labels.indexed)
          Expanded(
            child: _PillTab(
              label: label,
              isSelected: index == selectedIndex,
              onTap: () => onSelected(index),
              idleColor: idleColor ?? AppPalette.of(context).tab,
              textStyle: textStyle ?? AppStyles.semiBold15,
            ),
          ),
      ],
    );
  }
}

class _PillTab extends StatelessWidget {
  const _PillTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.idleColor,
    required this.textStyle,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color idleColor;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44.r,
          padding: EdgeInsets.symmetric(horizontal: 6.r),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? palette.activeTab : idleColor,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: textStyle.copyWith(
                color: isSelected ? palette.activeTabText : palette.tabText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
