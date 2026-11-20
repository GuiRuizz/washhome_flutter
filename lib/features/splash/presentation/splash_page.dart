import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_logo.dart';
import 'splash_controller.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) ref.read(splashControllerProvider.notifier).finish();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: FadeTransition(
          opacity: _opacity,
          child: Shimmer.fromColors(
            baseColor: AppColors.white,
            highlightColor: AppColors.metalHighlight,
            period: const Duration(milliseconds: 1800),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                WHLogo(onDark: true),
                SizedBox(height: 24),
                SizedBox(
                  width: 180,
                  height: 2,
                  child: ColoredBox(color: AppColors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
