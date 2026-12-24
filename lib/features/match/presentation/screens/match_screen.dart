import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/match_cubit.dart';
import '../widgets/events_view.dart';
import '../widgets/lineup_view.dart';
import '../widgets/match_header.dart';
import '../widgets/match_tab_bar.dart';
import '../widgets/stats_view.dart';

/// One match: the score, then its events, stats or lineups.
class MatchScreen extends StatelessWidget {
  const MatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MatchCubit>();

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Scaffold(
        body: BlocBuilder<MatchCubit, MatchState>(
          builder: (context, state) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MatchHeader(
                match: state.match,
                details: state.details,
                alertsOn: state.alertsOn,
                onAlertsPressed: cubit.toggleAlerts,
              ),
              MatchTabBar(selectedTab: state.tab, onSelected: cubit.selectTab),
              Expanded(
                child: SingleChildScrollView(
                  // Each tab starts scrolled to the top.
                  key: ValueKey(state.tab),
                  padding: EdgeInsets.all(16.r).copyWith(
                    bottom: 16.r + MediaQuery.paddingOf(context).bottom,
                  ),
                  child: switch (state.tab) {
                    MatchTab.events => EventsView(
                        match: state.match,
                        events: state.details.events,
                      ),
                    MatchTab.stats => StatsView(stats: state.details.stats),
                    MatchTab.lineup => LineupView(
                        match: state.match,
                        side: state.lineupSide,
                        players: state.details.lineup(state.lineupSide),
                        onSideSelected: cubit.selectLineup,
                      ),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
