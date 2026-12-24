import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/match_event.dart';
import 'empty_details.dart';
import 'event_row.dart';

/// Goals, cards and substitutions, newest first.
class EventsView extends StatelessWidget {
  const EventsView({super.key, required this.match, required this.events});

  final FootballMatch match;
  final List<MatchEvent> events;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) return const EmptyDetails('لسه مفيش أحداث');

    return Column(
      spacing: 8.r,
      children: [
        for (final event in events)
          EventRow(
            event: event,
            team: switch (event.side) {
              TeamSide.home => match.home,
              TeamSide.away => match.away,
            },
          ),
      ],
    );
  }
}
