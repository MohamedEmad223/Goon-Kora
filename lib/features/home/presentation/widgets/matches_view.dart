import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/configs/routes/routes.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/matches_cubit.dart';
import 'featured_match_card.dart';
import 'home_header.dart';
import 'other_matches_section.dart';

/// The matches tab: a day picker, the day's big match and the rest.
class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  void _openMatch(BuildContext context, FootballMatch match) =>
      Navigator.of(context).pushNamed(Routes.match, arguments: match);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchesCubit, MatchesState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeHeader(
            round: state.round,
            selectedDay: state.selectedDay,
            onDaySelected: context.read<MatchesCubit>().selectDay,
          ),
          Expanded(
            child: SingleChildScrollView(
              // Each day starts scrolled to the top.
              key: ValueKey(state.selectedDay),
              padding: EdgeInsets.fromLTRB(16.r, 16.r, 16.r, 20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FeaturedMatchCard(
                    featured: state.selectedMatches.featured,
                    onTap: () => _openMatch(
                      context,
                      state.selectedMatches.featured.match,
                    ),
                  ),
                  SizedBox(height: 18.r),
                  OtherMatchesSection(
                    matches: state.selectedMatches.others,
                    onMatchTap: (match) => _openMatch(context, match),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
