import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/helpers/kickoff_formatting.dart';
import 'package:goon_kora/core/models/football_match.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:material_ui/material_ui.dart';

/// The score in big digits, or the kickoff time before the match starts.
class MatchScore extends StatelessWidget {
  const MatchScore({
    super.key,
    required this.match,
    required this.size,
    required this.lineHeight,
    required this.color,
    required this.dashColor,
  });

  final FootballMatch match;

  /// Font size of the score. The kickoff time is always smaller.
  final double size;
  final double lineHeight;
  final Color color;
  final Color dashColor;

  static const double _kickoffSize = 58;

  @override
  Widget build(BuildContext context) {
    // Shrinks to fit two-digit scores and narrow screens.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: switch (match) {
        UpcomingMatch(:final kickoff) => _digits(kickoff.clock, _kickoffSize),
        StartedMatch(:final homeScore, :final awayScore) => Row(
            spacing: 14.r,
            children: [
              _digits('$homeScore', size),
              Container(
                width: size.r * 0.15,
                height: size.r * 0.065,
                color: dashColor,
              ),
              _digits('$awayScore', size),
            ],
          ),
      },
    );
  }

  Widget _digits(String text, double fontSize) => Text(
        text,
        style: AppStyles.display(fontSize, lineHeight: lineHeight)
            .copyWith(color: color),
      );
}
