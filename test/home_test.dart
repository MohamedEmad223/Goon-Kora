import 'package:flutter_test/flutter_test.dart';
import 'package:goon_kora/features/home/presentation/widgets/match_row.dart';

import 'helpers/open_home.dart';

void main() {
  setUpAll(loadAppAssets);

  testWidgets('opens on today and switches days', (tester) async {
    await openHome(tester);
    expect(find.text('لايف، الدقيقة 67'), findsOneWidget);
    expect(find.byType(MatchRow), findsNWidgets(4));

    await tapText(tester, 'امبارح');
    expect(find.text('هدف الفوز في الدقيقة 90+4'), findsOneWidget);

    await tapText(tester, 'بكرة');
    expect(find.text('الماتش الكبير'), findsOneWidget);
    expect(find.text('8:00'), findsOneWidget);
  });

  testWidgets('the home team and its score are on the right', (tester) async {
    await openHome(tester);
    double x(String text) => tester.getCenter(find.text(text)).dx;

    expect(x('نسور الدلتا'), greaterThan(x('2')));
    expect(x('2'), greaterThan(x('1')));
    expect(x('1'), greaterThan(x('بحارة إسكندرية')));
    expect(x('فرسان الصعيد'), greaterThan(x('نجوم الجيزة')));
  });

  testWidgets('the selected day survives a tab change', (tester) async {
    await openHome(tester);
    await tapText(tester, 'بكرة');
    await tapText(tester, 'الترتيب');
    expect(find.byType(MatchRow), findsNothing);

    await tapText(tester, 'الماتشات');
    expect(find.text('الماتش الكبير'), findsOneWidget);
  });

  for (final size in difficultSizes) {
    testWidgets('fits a $size screen with large text', (tester) async {
      useLargeText(tester);

      // Any overflow fails the test.
      await openHome(tester, size: size);
      await tapText(tester, 'امبارح');
      await tapText(tester, 'بكرة');
    });
  }
}
