import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import 'splash_controller.dart';

/// Brand splash: the logo drops in, bounces twice with squash & stretch over a
/// soft shadow, then the wordmark rises in. The native splash is the same plain
/// ink background, so the hand-off is seamless.
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

const _logo = 'assets/images/logo-mark.png';
const _logoSize = 112.0;
const _dropHeight = 260.0;

// Timeline in ms over [_total]: fall, impact, bounce 1, bounce 2, rest.
const _total = 1800.0;

TweenSequenceItem<double> _seg(
  double from,
  double to,
  double ms, [
  Curve curve = Curves.linear,
]) => TweenSequenceItem(
  tween: Tween(begin: from, end: to).chain(CurveTween(curve: curve)),
  weight: ms,
);

/// Height above the ground (negative = up). Ease-in falls and ease-out rises
/// read as gravity; each bounce is about a quarter of the previous one.
final _lift = TweenSequence<double>([
  _seg(-_dropHeight, 0, 520, Curves.easeInQuad), // 0-520 fall
  _seg(0, 0, 80), // 520-600 squash on the ground
  _seg(0, -70, 220, Curves.easeOutQuad), // 600-820
  _seg(-70, 0, 220, Curves.easeInQuad), // 820-1040
  _seg(0, -18, 110, Curves.easeOutQuad), // 1040-1150
  _seg(-18, 0, 110, Curves.easeInQuad), // 1150-1260
  _seg(0, 0, 540), // 1260-1800 rest
]);

/// Vertical scale (horizontal is its inverse, so the volume looks constant):
/// stretched while falling, squashed on each impact, springing back.
final _squash = TweenSequence<double>([
  _seg(1, 1.08, 520, Curves.easeIn), // 0-520 stretch in the fall
  _seg(1.08, 0.8, 80, Curves.easeOut), // 520-600 impact
  _seg(0.8, 1.05, 120, Curves.easeOut), // 600-720 rebound
  _seg(1.05, 1, 100, Curves.easeInOut), // 720-820
  _seg(1, 1, 220), // 820-1040
  _seg(1, 0.9, 50, Curves.easeOut), // 1040-1090 second impact
  _seg(0.9, 1, 90, Curves.easeOut), // 1090-1180
  _seg(1, 1, 80), // 1180-1260
  _seg(1, 0.96, 60, Curves.easeOut), // 1260-1320 last tap
  _seg(0.96, 1, 80, Curves.easeOut), // 1320-1400
  _seg(1, 1, 400), // 1400-1800
]);

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  late final Animation<double> _wordmark = CurvedAnimation(
    parent: _controller,
    curve: const Interval(
      1100 / _total,
      1600 / _total,
      curve: Curves.easeOutCubic,
    ),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    // Reduced motion: show the final frame, no bounce.
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      Future<void>.delayed(const Duration(milliseconds: 600), _finish);
    } else {
      // Start once the logo is decoded, so the drop never plays without it.
      precacheImage(const AssetImage(_logo), context).whenComplete(() {
        if (mounted) _controller.forward().whenComplete(_finish);
      });
    }
  }

  void _finish() {
    if (mounted) ref.read(splashControllerProvider.notifier).finish();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme.headlineMedium?.copyWith(
      color: AppColors.white,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.6,
    );
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: Center(
        child: Semantics(
          label: 'Wash Home',
          child: ExcludeSemantics(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _controller.value;
                final lift = _lift.transform(t);
                final sy = _squash.transform(t);
                // Shadow tightens and darkens as the logo nears the ground.
                final near = 1 - (-lift / _dropHeight).clamp(0.0, 1.0);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Opacity(
                      opacity: (t * _total / 120).clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, lift),
                        child: Transform(
                          alignment: Alignment.bottomCenter,
                          transform: Matrix4.diagonal3Values(1 / sy, sy, 1),
                          child: Image.asset(
                            _logo,
                            width: _logoSize,
                            height: _logoSize,
                            filterQuality: FilterQuality.medium,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: _logoSize * (0.45 + 0.4 * near) / sy,
                      height: 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.black.withValues(alpha: 0.45 * near),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.35 * near),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Opacity(
                      opacity: _wordmark.value,
                      child: Transform.translate(
                        offset: Offset(0, 14 * (1 - _wordmark.value)),
                        child: Text.rich(
                          TextSpan(
                            text: 'Wash ',
                            children: [
                              TextSpan(
                                text: 'Home',
                                style: TextStyle(color: AppColors.signal),
                              ),
                            ],
                          ),
                          style: text,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
