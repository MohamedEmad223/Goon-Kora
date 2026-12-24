import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../cubit/predictions_cubit.dart';
import 'friends_section.dart';
import 'prediction_card.dart';
import 'predictions_header.dart';
import 'save_button.dart';

/// The predictions tab: guess the scores and compare points with friends.
class PredictionsView extends StatelessWidget {
  const PredictionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PredictionsCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const PredictionsHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.r, 14.r, 16.r, 18.r),
            child: BlocBuilder<PredictionsCubit, PredictionsState>(
              builder: (context, state) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12.r,
                children: [
                  for (final prediction in state.predictions)
                    PredictionCard(
                      prediction: prediction,
                      onHomeChanged: (change) =>
                          cubit.changeHomeScore(prediction, change),
                      onAwayChanged: (change) =>
                          cubit.changeAwayScore(prediction, change),
                    ),
                  SaveButton(isSaved: state.isSaved, onPressed: cubit.save),
                  FriendsSection(friends: state.friends),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
