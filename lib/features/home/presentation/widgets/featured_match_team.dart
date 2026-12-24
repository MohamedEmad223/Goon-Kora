import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goon_kora/core/models/team.dart';
import 'package:goon_kora/core/theme/app_styles.dart';
import 'package:goon_kora/core/widgets/shirt_icon.dart';
import 'package:material_ui/material_ui.dart';

import '../home_palette.dart';

class FeaturedMatchTeam extends StatelessWidget {
  const FeaturedMatchTeam({super.key, required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92.r,
      child: Column(
        children: [
          ShirtIcon(
            kit: team.kitFor(Theme.of(context).brightness),
            size: 60.r,
          ),
          SizedBox(height: 6.r),
          Text(
            team.name,
            textAlign: TextAlign.center,
            style: AppStyles.semiBold14.copyWith(
              color: HomePalette.of(context).featuredText,
              height: 20 / 14,
            ),
          ),
        ],
      ),
    );
  }
}
