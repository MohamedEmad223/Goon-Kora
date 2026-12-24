import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/features/home/presentation/widgets/featured_match_card.dart';
import 'package:goon_kora/features/match/presentation/screens/match_screen.dart';
import 'package:goon_kora/features/match/presentation/widgets/event_row.dart';
import 'package:goon_kora/features/match/presentation/widgets/player_marker.dart';
import 'package:goon_kora/features/match/presentation/widgets/stat_row.dart';

import 'helpers/open_home.dart';

void main() {
  setUpAll(loadAppAssets);

  Future<void> openFeaturedMatch(WidgetTester tester) async {
    await tester.tap(find.byType(FeaturedMatchCard));
    await tester.pumpAndSettle();
    expect(find.byType(MatchScreen), findsOneWidget);
  }

  testWidgets('shows events, stats and both lineups', (tester) async {
    await openHome(tester);
    await openFeaturedMatch(tester);
    expect(find.byType(EventRow), findsNWidgets(5));
    expect(find.text('كريم الشامي 12\nعلي رمزي 63'), findsOneWidget);
    expect(find.text('مروان عادل 44'), findsOneWidget);

    await tapText(tester, 'الإحصائيات');
    expect(find.byType(StatRow), findsNWidgets(6));

    await tapText(tester, 'التشكيل');
    expect(find.byType(PlayerMarker), findsNWidgets(11));
    expect(find.text('فتحي'), findsOneWidget);

    await tester.tap(find.text('بحارة إسكندرية').last);
    await tester.pumpAndSettle();
    expect(find.text('فتحي'), findsNothing);
    expect(find.text('البنا'), findsOneWidget);
  });

  testWidgets('the back button returns to the matches', (tester) async {
    await openHome(tester);
    await openFeaturedMatch(tester);
    await tapLabel(tester, 'رجوع للماتشات');
    expect(find.byType(MatchScreen), findsNothing);
  });

  testWidgets('the bell is remembered for that match only', (tester) async {
    await openHome(tester);
    await openFeaturedMatch(tester);
    await tapLabel(tester, 'إشعارات الماتش');

    Object? saved(String id) =>
        CacheHelper().getData(key: '${AppConstants.matchAlertsPrefix}$id');
    expect(saved('delta-alexandria'), false);
    expect(saved('upper_egypt-giza'), isNull);

    await tapLabel(tester, 'رجوع للماتشات');
    await openFeaturedMatch(tester);
    await tapLabel(tester, 'إشعارات الماتش');
    expect(saved('delta-alexandria'), true);
  });

  testWidgets('a match without details says so', (tester) async {
    await openHome(tester);
    await tapText(tester, '9:30');
    expect(find.byType(MatchScreen), findsOneWidget);
    expect(find.text('9:30'), findsOneWidget);
    expect(find.text('لسه مفيش أحداث'), findsOneWidget);
    await tapText(tester, 'الإحصائيات');
    expect(find.text('لسه مفيش إحصائيات'), findsOneWidget);
    await tapText(tester, 'التشكيل');
    expect(find.text('التشكيل لسه منزلش'), findsOneWidget);
  });

  for (final size in difficultSizes) {
    testWidgets('fits a $size screen with large text', (tester) async {
      useLargeText(tester);

      // Any overflow fails the test.
      await openHome(tester, size: size);
      await openFeaturedMatch(tester);
      await tapText(tester, 'الإحصائيات');
      await tapText(tester, 'التشكيل');
    });
  }
}
