import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/standings_cubit.dart';
import 'player_ranking.dart';
import 'standings_header.dart';
import 'standings_table.dart';

/// The table tab: league standings, top scorers and top assists.
class StandingsView extends StatelessWidget {
  const StandingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StandingsCubit, StandingsState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StandingsHeader(
            selectedTab: state.tab,
            onSelected: context.read<StandingsCubit>().selectTab,
          ),
          Expanded(
            child: SingleChildScrollView(
              // Each tab starts scrolled to the top.
              key: ValueKey(state.tab),
              padding: EdgeInsets.all(16.r),
              child: switch (state.tab) {
                StandingsTab.standings =>
                  StandingsTable(standings: state.standings),
                StandingsTab.scorers =>
                  PlayerRanking(players: state.scorers, unit: 'أهداف'),
                StandingsTab.assists =>
                  PlayerRanking(players: state.assisters, unit: 'أسيستات'),
              },
            ),
          ),
        ],
      ),
    );
  }
}
