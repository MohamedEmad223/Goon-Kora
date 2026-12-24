import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/core/helpers/app_constants.dart';
import 'package:goon_kora/core/helpers/cache_helper.dart';
import 'package:goon_kora/features/predictions/presentation/widgets/score_stepper.dart';
import 'package:goon_kora/features/predictions/presentation/widgets/friend_row.dart';

import 'helpers/open_home.dart';

void main() {
  setUpAll(loadAppAssets);

  Future<void> openPredictions(WidgetTester tester) =>
      tapText(tester, 'التوقعات');

  List<int> scores(WidgetTester tester) => [
        for (final stepper
            in tester.widgetList<ScoreStepper>(find.byType(ScoreStepper)))
          stepper.score,
      ];

  testWidgets('scores change one team at a time', (tester) async {
    await openHome(tester);
    await openPredictions(tester);
    expect(scores(tester), [1, 2, 2, 0]);
    expect(find.byType(FriendRow), findsNWidgets(4));

    await tapLabel(tester, 'زود جول لـفرسان الصعيد');
    await tapLabel(tester, 'نقص جول من بحارة إسكندرية');
    expect(scores(tester), [2, 2, 1, 0]);
  });

  testWidgets('scores stay between 0 and 15', (tester) async {
    await openHome(tester);
    await openPredictions(tester);
    await tapLabel(tester, 'نقص جول من نجوم الجيزة');
    for (var i = 0; i < 16; i++) {
      await tapLabel(tester, 'زود جول لـفرسان الصعيد');
    }
    expect(scores(tester), [15, 2, 2, 0]);
  });

  testWidgets('saving keeps the scores until one changes', (tester) async {
    await openHome(tester);
    await openPredictions(tester);
    await tapLabel(tester, 'زود جول لـنسور الدلتا');
    await tapText(tester, 'احفظ توقعاتي');
    expect(find.text('توقعاتك اتحفظت'), findsOneWidget);
    expect(
      CacheHelper().getData(key: AppConstants.predictions),
      '{"upper_egypt-delta":[1,3],"alexandria-giza":[2,0]}',
    );

    await tapLabel(tester, 'زود جول لـنسور الدلتا');
    expect(find.text('احفظ توقعاتي'), findsOneWidget);
  });

  testWidgets('saved scores come back after a restart', (tester) async {
    await openHome(tester, saved: {
      AppConstants.predictions:
          '{"upper_egypt-delta":[4,3],"alexandria-giza":[0,1]}',
    });
    await openPredictions(tester);
    expect(scores(tester), [4, 3, 0, 1]);
    expect(find.text('توقعاتك اتحفظت'), findsOneWidget);
  });

  for (final size in difficultSizes) {
    testWidgets('fits a $size screen with large text', (tester) async {
      useLargeText(tester);

      // Any overflow fails the test.
      await openHome(tester, size: size);
      await openPredictions(tester);
      await tapText(tester, 'احفظ توقعاتي');
    });
  }
}
