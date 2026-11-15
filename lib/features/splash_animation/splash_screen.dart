import 'dart:async';

import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.holdFor = const Duration(milliseconds: 600),
  });

  final VoidCallback onFinished;
  final Duration holdFor;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  static const double _designWidth = 430;
  static const Color _baseColor = Color(0xFF343431);

  static const String _bg = 'assets/images/splash_bg.png';
  static const String _ornamentLeft = 'assets/images/ornament_left.png';
  static const String _ornamentRight = 'assets/images/ornament_right.png';
  static const String _lantern = 'assets/images/lantern.png';
  static const String _skyline = 'assets/images/mosque_line.png';
  static const String _logo = 'assets/images/islami_splash.png';
  static const String _branding = 'assets/images/islami_branding.png';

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
          if (mounted) widget.onFinished();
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
          _bg,
          _ornamentLeft,
          _ornamentRight,
          _lantern,
          _skyline,
          _logo,
          _branding,
        ])
          precacheImage(AssetImage(path), context),
      ]);
    } catch (_) {

    }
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

  Widget _appear(Animation<double> animation, Widget child,
      {Offset from = Offset.zero}) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(begin: from, end: Offset.zero)
            .animate(animation),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final s = size.width / _designWidth;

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
            child: Image.asset(_bg, fit: BoxFit.cover),
          ),


          Positioned(
            left: 0,
            top: 40 * s,
            width: 100 * s,
            child: _appear(ornamentAnim, Image.asset(_ornamentLeft),
                from: const Offset(-0.3, 0)),
          ),
          Positioned(
            right: 0,
            top: 30 * s,
            width: 110 * s,
            child: _appear(ornamentAnim, Image.asset(_ornamentRight),
                from: const Offset(0.3, 0)),
          ),


          Positioned(
            top: -60 * s,
            left: (size.width - 88 * s) / 2,
            width: 88 * s,
            child: _appear(lanternAnim, Image.asset(_lantern),
                from: const Offset(0, -0.25)),
          ),


          Positioned(
            left: 15 * s,
            width: 400 * s,
            bottom: 88 * s + safeBottom,
            child: FadeTransition(
              opacity: skylineAnim,
              child: Image.asset(_skyline),
            ),
          ),


          Center(
            child: Transform.translate(
              offset: Offset(0, 24 * s),
              child: FadeTransition(
                opacity: logoAnim,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.92, end: 1.0).animate(logoAnim),
                  child: Image.asset(_logo, width: 240 * s),
                ),
              ),
            ),
          ),


          Positioned(
            left: (size.width - 130 * s) / 2,
            width: 130 * s,
            bottom: 36 * s + safeBottom,
            child: FadeTransition(
              opacity: brandingAnim,
              child: Image.asset(_branding),
            ),
          ),
        ],
      ),
    );
  }
}
