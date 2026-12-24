import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/onboarding_cubit.dart';
import '../onboarding_palette.dart';
import 'onboarding_page.dart';
import 'page_parallax.dart';
import 'team_card.dart';

/// Page 2: favorite team.
class TeamPage extends StatelessWidget {
  const TeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(
        top: OnboardingInsets.belowSkip(context) + 4.r,
        bottom: OnboardingInsets.aboveControls(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: OnboardingInsets.side),
            child: OnboardingText(
              palette: isDark
                  ? OnboardingPalette.teamDark
                  : OnboardingPalette.teamLight,
              title: 'بتشجع مين؟',
              text: 'ماتشات فريقك هتظهرلك الأول دايماً.',
              gap: 8.r,
            ),
          ),
          SizedBox(height: 20.r),
          const Expanded(child: _TeamGrid()),
        ],
      ),
    );
  }
}

class _TeamGrid extends StatelessWidget {
  const _TeamGrid();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) =>
          previous.selectedTeam != current.selectedTeam,
      builder: (context, state) => GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: OnboardingInsets.side),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 84.r,
          mainAxisSpacing: 10.r,
          crossAxisSpacing: 10.r,
        ),
        itemCount: state.teams.length,
        itemBuilder: (context, index) {
          final team = state.teams[index];
          return PageParallax(
            // Lower rows travel further, so the grid arrives row by row.
            distance: 40.0 * (index ~/ 2 + 1),
            child: TeamCard(
              team: team,
              isSelected: team == state.selectedTeam,
              onTap: () => cubit.selectTeam(team),
            ),
          );
        },
      ),
    );
  }
}
