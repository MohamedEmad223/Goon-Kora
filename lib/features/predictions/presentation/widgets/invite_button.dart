import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

class InviteButton extends StatelessWidget {
  const InviteButton({super.key});

  // TODO: Send a real invite, then show "اتبعت الدعوة" on the button.
  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('قريباً')));
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _showComingSoon(context),
        child: Container(
          height: 44.r,
          padding: EdgeInsets.symmetric(horizontal: 4.r),
          alignment: Alignment.center,
          child: Text(
            'اعزم صاحبك',
            style: AppStyles.bold14
                .copyWith(color: AppPalette.of(context).link),
          ),
        ),
      ),
    );
  }
}
