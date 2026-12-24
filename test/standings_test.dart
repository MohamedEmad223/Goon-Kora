import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/features/standings/presentation/widgets/leader_card.dart';
import 'package:goon_kora/features/standings/presentation/widgets/ranked_player_row.dart';
import 'package:goon_kora/features/standings/presentation/widgets/standings_row.dart';

import 'helpers/open_home.dart';

void main() {
  setUpAll(loadAppAssets);

  Future<void> openStandings(WidgetTester tester) =>
      tapText(tester, 'الترتيب');

  testWidgets('shows the table, scorers and assists', (tester) async {
    await openHome(tester);
    await openStandings(tester);
    expect(find.byType(StandingsRow), findsNWidgets(10));
    expect(find.text('+14'), findsOneWidget);
    expect(find.text('-16'), findsOneWidget);

    Finder leader(String name) => find.descendant(
        of: find.byType(LeaderCard), matching: find.text(name));

    await tapText(tester, 'الهدافين');
    expect(leader('كريم الشامي'), findsOneWidget);
    expect(find.text('أهداف في 9 ماتشات'), findsOneWidget);
    expect(find.byType(RankedPlayerRow), findsNWidgets(5));

    await tapText(tester, 'الأسيست');
    expect(leader('سيف الجندي'), findsOneWidget);
    expect(find.text('أسيستات في 9 ماتشات'), findsOneWidget);
  });

  for (final size in difficultSizes) {
    testWidgets('fits a $size screen with large text', (tester) async {
      useLargeText(tester);

      // Any overflow fails the test.
      await openHome(tester, size: size);
      await openStandings(tester);
      await tapText(tester, 'الهدافين');
      await tapText(tester, 'الأسيست');
    });
  }
}
