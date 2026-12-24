import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/helpers/kickoff_formatting.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:goon_kora/core/widgets/app_icon_button.dart';
import 'package:goon_kora/core/widgets/match_status_tag.dart';
import 'package:material_ui/material_ui.dart';

/// The back button, match status and alerts bell.
class MatchTopBar extends StatelessWidget {
  const MatchTopBar({
    super.key,
    required this.match,
    required this.alertsOn,
    required this.onAlertsPressed,
  });

  final FootballMatch match;
  final bool alertsOn;
  final VoidCallback onAlertsPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppIconButton(
          icon: AppAssets.back,
          label: 'رجوع للماتشات',
          color: Colors.white,
          onTap: () => Navigator.of(context).maybePop(),
        ),
        MatchStatusTag(
          match: match,
          // The kickoff time shows in place of the score.
          upcomingLabel: switch (match) {
            UpcomingMatch(:final kickoff) => kickoff.periodLabel,
            StartedMatch() => '',
          },
          isOnDark: true,
        ),
        AppIconButton(
          icon: alertsOn ? AppAssets.bellOn : AppAssets.bellOff,
          label: 'إشعارات الماتش',
          color: alertsOn ? AppColors.yellow : Colors.white,
          isToggled: alertsOn,
          onTap: onAlertsPressed,
        ),
      ],
    );
  }
}
