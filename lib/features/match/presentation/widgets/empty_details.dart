import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Shown in place of match details that aren't available.
class EmptyDetails extends StatelessWidget {
  const EmptyDetails(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 32.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: AppStyles.medium14.copyWith(color: colors.onSurfaceVariant),
      ),
    );
  }
}
