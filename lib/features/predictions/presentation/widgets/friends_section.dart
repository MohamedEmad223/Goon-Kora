import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/friend_score.dart';
import 'friend_row.dart';
import 'invite_button.dart';

/// The friends ranking.
class FriendsSection extends StatelessWidget {
  const FriendsSection({super.key, required this.friends});

  final List<FriendScore> friends;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 6.r),
      child: Column(
        spacing: 6.r,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'شلة القهوة',
                  style: AppStyles.display(24, lineHeight: 30)
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),
              ),
              const InviteButton(),
            ],
          ),
          for (final friend in friends) FriendRow(friend: friend),
        ],
      ),
    );
  }
}
