import 'package:flutter_svg/flutter_svg.dart';
import 'package:goon_kora/core/helpers/app_assets.dart';
import 'package:material_ui/material_ui.dart';

/// The logo's ball, which drops into place once with a small bounce.
///
/// It appears in place, without moving, when the phone has reduced motion on.
class DroppingBall extends StatefulWidget {
  const DroppingBall({super.key, required this.isDropping});

  /// The ball waits above the letter until this becomes true.
  final bool isDropping;

  // Shows the ball above the letter for a moment before it falls.
  static const Duration _delay = Duration(milliseconds: 300);
  static const Duration _drop = Duration(milliseconds: 900);

  /// How long until the ball is at rest.
  static final Duration duration = _delay + _drop;

  @override
  State<DroppingBall> createState() => _DroppingBallState();
}

class _DroppingBallState extends State<DroppingBall>
    with SingleTickerProviderStateMixin {
  // The drop height, as a multiple of the ball's own height.
  static const double _dropHeight = 2;

  // Goes slightly past the end and comes back.
  static const Curve _bounce = Cubic(0.3, 1.5, 0.5, 1);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: DroppingBall.duration,
  );

  late final Animation<Offset> _position = Tween(
    begin: const Offset(0, -_dropHeight),
    end: Offset.zero,
  ).animate(CurvedAnimation(
    parent: _controller,
    curve: Interval(
      DroppingBall._delay.inMilliseconds /
          DroppingBall.duration.inMilliseconds,
      1,
      curve: _bounce,
    ),
  ));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _controller.value = 1;
  }

  @override
  void didUpdateWidget(DroppingBall oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isDropping && !oldWidget.isDropping) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _position,
      child: SvgPicture.asset(AppAssets.logoBall, excludeFromSemantics: true),
    );
  }
}
