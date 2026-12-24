import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/widgets/app_icon.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_event.dart';

class EventIcon extends StatelessWidget {
  const EventIcon({super.key, required this.event});

  final MatchEvent event;

  static const double _size = 32;

  @override
  Widget build(BuildContext context) {
    return switch (event) {
      GoalEvent() => const AppIcon(AppAssets.eventGoal, size: _size),
      YellowCardEvent() => const AppIcon(AppAssets.eventCard, size: _size),
      SubstitutionEvent() => AppIcon(
          AppAssets.eventSubstitution,
          size: _size,
          color: AppPalette.of(context).link,
        ),
    };
  }
}
