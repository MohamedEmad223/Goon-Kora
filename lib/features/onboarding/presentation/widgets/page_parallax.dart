import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Tells the widgets of a page how far it is scrolled from the center:
/// 0 when centered, 1 when fully past it, -1 when it is still the next page.
class PageOffset extends InheritedWidget {
  const PageOffset({super.key, required this.value, required super.child});

  final double value;

  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PageOffset>()?.value ?? 0;

  @override
  bool updateShouldNotify(PageOffset oldWidget) => value != oldWidget.value;
}

/// Fades its child and moves it an extra [distance] as the page scrolls.
///
/// Giving items different distances makes them arrive one after another.
class PageParallax extends StatelessWidget {
  const PageParallax({super.key, this.distance = 0, required this.child});

  final double distance;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final offset = PageOffset.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final dx = reduceMotion ? 0.0 : offset * distance.r * (isRtl ? 1 : -1);

    return Opacity(
      opacity: (1 - offset.abs() * 1.3).clamp(0.0, 1.0),
      child: Transform.translate(offset: Offset(dx, 0), child: child),
    );
  }
}
