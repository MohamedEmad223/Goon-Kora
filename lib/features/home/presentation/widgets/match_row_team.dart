import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/shirt_icon.dart';
import 'package:material_ui/material_ui.dart';

/// A team's shirt and name, with the shirt at the outer edge of the row.
class MatchRowTeam extends StatelessWidget {
  const MatchRowTeam.home(this.team, {super.key}) : _isHome = true;
  const MatchRowTeam.away(this.team, {super.key}) : _isHome = false;

  final Team team;
  final bool _isHome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shirt = ShirtIcon(kit: team.kitFor(theme.brightness), size: 28.r);
    final name = Expanded(
      child: Text(
        team.name,
        textAlign: _isHome ? TextAlign.start : TextAlign.end,
        style: AppStyles.semiBold13.copyWith(
          color: theme.colorScheme.onSurface,
          height: 18 / 13,
        ),
      ),
    );

    return Row(
      spacing: 8.r,
      children: _isHome ? [shirt, name] : [name, shirt],
    );
  }
}
