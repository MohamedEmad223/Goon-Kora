import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../home_palette.dart';

class DayTab extends StatelessWidget {
  const DayTab({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = HomePalette.of(context);

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? palette.activeTab : palette.tab,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            label,
            style: AppStyles.semiBold15.copyWith(
              color: isSelected ? palette.activeTabText : palette.tabText,
            ),
          ),
        ),
      ),
    );
  }
}
