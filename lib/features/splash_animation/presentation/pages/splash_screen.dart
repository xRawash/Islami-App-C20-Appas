import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/features/splash_animation/presentation/cubit/splash_cubit.dart';
import 'package:quran_app_abbas/features/splash_animation/presentation/cubit/splash_state.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
    this.holdFor = const Duration(milliseconds: 600),
  });

  final Duration holdFor;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SplashCubit>(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is SplashCompleted) {
            Navigator.of(context).pushReplacementNamed(
              state.isFinishedOnboarding
                  ? RoutesManager.mainLayout
                  : RoutesManager.onboardingScreen,
            );
          }
        },
        child: _SplashView(holdFor: holdFor),
      ),
    );
  }
}

class _SplashView extends StatefulWidget {
  const _SplashView({required this.holdFor});

  final Duration holdFor;

  @override
  State<_SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<_SplashView>
    with SingleTickerProviderStateMixin {
  static const double _designWidth = 430;
  static const Color _baseColor = Color(0xFF343431);

  late final AnimationController _controller;
  Timer? _holdTimer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _holdTimer = Timer(widget.holdFor, () {
          if (mounted) {
            context.read<SplashCubit>().completeSplash();
          }
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _start();
  }

  Future<void> _start() async {
    try {
      await Future.wait([
        for (final path in [
          ImageAssets.splashBg,
          ImageAssets.ornamentLeft,
          ImageAssets.ornamentRight,
          ImageAssets.lantern,
          ImageAssets.mosqueLine,
          ImageAssets.islamiSplash,
          ImageAssets.islamiBranding,
        ])
          precacheImage(AssetImage(path), context),
      ]);
    } catch (_) {}
    if (!mounted) return;
    _controller.forward();
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _interval(double begin, double end) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(begin, end, curve: Curves.easeOut),
    );
  }

  Widget _appear(
    Animation<double> animation,
    Widget child, {
    Offset from = Offset.zero,
  }) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(begin: from, end: Offset.zero).animate(animation),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = ScreenUtilPlus().screenWidth;
    final safeBottom = ScreenUtilPlus().bottomBarHeight;
    final s = screenWidth / _designWidth;

    final bgAnim = _interval(0.0, 0.35);
    final ornamentAnim = _interval(0.10, 0.55);
    final lanternAnim = _interval(0.15, 0.70);
    final logoAnim = _interval(0.20, 0.60);
    final skylineAnim = _interval(0.40, 0.85);
    final brandingAnim = _interval(0.60, 1.00);

    return Scaffold(
      backgroundColor: _baseColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          FadeTransition(
            opacity: bgAnim,
            child: Image.asset(ImageAssets.splashBg, fit: BoxFit.cover),
          ),
          Positioned(
            left: 0,
            top: 40 * s,
            width: 100 * s,
            child: _appear(
              ornamentAnim,
              Image.asset(ImageAssets.ornamentLeft),
              from: const Offset(-0.3, 0),
            ),
          ),
          Positioned(
            right: 0,
            top: 30 * s,
            width: 110 * s,
            child: _appear(
              ornamentAnim,
              Image.asset(ImageAssets.ornamentRight),
              from: const Offset(0.3, 0),
            ),
          ),
          Positioned(
            top: -60 * s,
            left: (screenWidth - 88 * s) / 2,
            width: 88 * s,
            child: _appear(
              lanternAnim,
              Image.asset(ImageAssets.lantern),
              from: const Offset(0, -0.25),
            ),
          ),
          Positioned(
            left: 15 * s,
            width: 400 * s,
            bottom: 88 * s + safeBottom,
            child: FadeTransition(
              opacity: skylineAnim,
              child: Image.asset(ImageAssets.mosqueLine),
            ),
          ),
          Center(
            child: Transform.translate(
              offset: Offset(0, 24 * s),
              child: FadeTransition(
                opacity: logoAnim,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.92, end: 1.0).animate(logoAnim),
                  child: Image.asset(ImageAssets.islamiSplash, width: 240 * s),
                ),
              ),
            ),
          ),
          Positioned(
            left: (screenWidth - 130 * s) / 2,
            width: 130 * s,
            bottom: 36 * s + safeBottom,
            child: FadeTransition(
              opacity: brandingAnim,
              child: Image.asset(ImageAssets.islamiBranding),
            ),
          ),
        ],
      ),
    );
  }
}
