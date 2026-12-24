import 'package:goon_kora/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Colors only the match page uses.
class MatchPalette {
  const MatchPalette({
    required this.header,
    required this.idleTeamTab,
    required this.pitch,
    required this.pitchLine,
  });

  factory MatchPalette.of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? _dark : _light;

  final Color header;
  final Color idleTeamTab;
  final Color pitch;
  final Color pitchLine;

  // The same in both themes.
  static const Color scorers = Color(0xFFD5DAEE);
  static const Color awayBar = Color(0xFF12A5A0);
  static const Color homePlayer = AppColors.blue;
  static const Color homePlayerText = Colors.white;
  static const Color awayPlayer = Color(0xFFFFE07A);
  static const Color awayPlayerText = AppColors.navy;

  static const _light = MatchPalette(
    header: AppColors.navy,
    idleTeamTab: Colors.white,
    pitch: Color(0xFF1C6B4A),
    pitchLine: Color(0xFF7DB89E),
  );

  static const _dark = MatchPalette(
    header: AppColors.surfaceDark,
    idleTeamTab: Color(0xFF1E2853),
    pitch: Color(0xFF123F33),
    pitchLine: Color(0xFF4C8A74),
  );
}
