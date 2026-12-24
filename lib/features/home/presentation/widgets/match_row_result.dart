import 'package:goon_kora/core/helpers/kickoff_formatting.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/theme/app_palette.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// The score or kickoff time, with the match status below it.
class MatchRowResult extends StatelessWidget {
  const MatchRowResult({super.key, required this.match});

  final FootballMatch match;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final result = switch (match) {
      // Reads right to left, so the home score is on the right.
      StartedMatch(:final homeScore, :final awayScore) =>
        '$homeScore : $awayScore',
      UpcomingMatch(:final kickoff) => kickoff.clock,
    };
    final (status, statusColor) = switch (match) {
      LiveMatch(:final minute) => (
          'الدقيقة $minute',
          AppPalette.of(context).link,
        ),
      FinishedMatch() => ('انتهت', colors.onSurfaceVariant),
      UpcomingMatch(:final kickoff) => (
          kickoff.periodLabel,
          colors.onSurfaceVariant,
        ),
    };

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        children: [
          Text(
            result,
            style: AppStyles.display(24, lineHeight: 28)
                .copyWith(color: colors.onSurface),
          ),
          Text(
            status,
            style: AppStyles.semiBold12
                .copyWith(color: statusColor, height: 16 / 12),
          ),
        ],
      ),
    );
  }
}
