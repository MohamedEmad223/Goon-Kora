import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/friend_score.dart';

/// A friend's rank and points. The user's own row is yellow.
class FriendRow extends StatelessWidget {
  const FriendRow({super.key, required this.friend});

  final FriendScore friend;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textColor = friend.isUser ? AppColors.navy : colors.onSurface;

    return Container(
      constraints: BoxConstraints(minHeight: 46.r),
      padding: EdgeInsets.symmetric(horizontal: 14.r),
      decoration: BoxDecoration(
        color: friend.isUser ? AppColors.yellow : colors.surface,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        spacing: 8.r,
        children: [
          SizedBox(
            width: 28.r,
            child: Text(
              '${friend.rank}',
              style: AppStyles.display(22, lineHeight: 28)
                  .copyWith(color: textColor),
            ),
          ),
          Expanded(
            child: Text(
              friend.name,
              style: AppStyles.semiBold15.copyWith(color: textColor),
            ),
          ),
          Text.rich(
            TextSpan(
              text: '${friend.points}',
              style: AppStyles.display(24, lineHeight: 30),
              children: [
                TextSpan(text: ' نقطة', style: AppStyles.regular13),
              ],
            ),
            style: TextStyle(color: textColor),
          ),
        ],
      ),
    );
  }
}
