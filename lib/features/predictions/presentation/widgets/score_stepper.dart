import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/app_icon_button.dart';
import 'package:material_ui/material_ui.dart';

/// A number with plus and minus buttons.
class ScoreStepper extends StatelessWidget {
  const ScoreStepper({
    super.key,
    required this.score,
    required this.increaseLabel,
    required this.decreaseLabel,
    required this.onChanged,
  });

  final int score;
  final String increaseLabel;
  final String decreaseLabel;

  /// Called with 1 or -1.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          _button(context, AppAssets.plus, increaseLabel, 1),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$score',
                style: AppStyles.display(38, lineHeight: 48)
                    .copyWith(color: theme.colorScheme.onSurface),
              ),
            ),
          ),
          _button(context, AppAssets.minus, decreaseLabel, -1),
        ],
      ),
    );
  }

  Widget _button(BuildContext context, String icon, String label, int change) =>
      AppIconButton(
        icon: icon,
        label: label,
        color: AppPalette.of(context).link,
        iconSize: 22,
        height: 48,
        onTap: () => onChanged(change),
      );
}
