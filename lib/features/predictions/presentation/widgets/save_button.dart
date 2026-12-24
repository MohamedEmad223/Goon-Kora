import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

class SaveButton extends StatelessWidget {
  const SaveButton({super.key, required this.isSaved, required this.onPressed});

  final bool isSaved;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final savedColor = isDark ? AppPalette.of(context).tab : AppColors.navy;

    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 52.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSaved ? savedColor : AppColors.yellow,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            isSaved ? 'توقعاتك اتحفظت' : 'احفظ توقعاتي',
            style: AppStyles.bold16
                .copyWith(color: isSaved ? Colors.white : AppColors.navy),
          ),
        ),
      ),
    );
  }
}
