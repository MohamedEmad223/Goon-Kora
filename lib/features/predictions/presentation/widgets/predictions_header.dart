import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

class PredictionsHeader extends StatelessWidget {
  const PredictionsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenHeader(
      color: AppColors.blue,
      padding: EdgeInsets.fromLTRB(20.r, 20.r, 20.r, 16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2.r,
        children: [
          Text(
            'توقع يا فنان',
            style: AppStyles.display(46, lineHeight: 50)
                .copyWith(color: Colors.white),
          ),
          Text(
            'النتيجة بالظبط 3 نقط، والفايز بس نقطة',
            style: AppStyles.regular14
                .copyWith(color: Colors.white, height: 22 / 14),
          ),
        ],
      ),
    );
  }
}
