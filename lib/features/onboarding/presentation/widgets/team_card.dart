import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/shirt_icon.dart';
import 'package:material_ui/material_ui.dart';

class TeamCard extends StatelessWidget {
  const TeamCard({
    super.key,
    required this.team,
    required this.isSelected,
    required this.onTap,
  });

  final Team team;
  final bool isSelected;
  final VoidCallback onTap;

  static const Color _selectedDark = Color(0xFF26337A);
  static const Duration _duration = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedColor = isDark ? _selectedDark : AppColors.navy;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: _duration,
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(horizontal: 10.r),
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              width: 3.r,
              color: AppColors.yellow.withValues(alpha: isSelected ? 1 : 0),
            ),
          ),
          child: Row(
            children: [
              ShirtIcon(
                // A selected card is dark in both themes.
                kit: isDark || isSelected ? team.darkKit : team.lightKit,
                size: 36.r,
              ),
              SizedBox(width: 9.r),
              Expanded(
                child: AnimatedDefaultTextStyle(
                  duration: _duration,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium!
                      .merge(AppStyles.semiBold14)
                      .copyWith(
                        color: isSelected
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                  child: Text(team.name),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
