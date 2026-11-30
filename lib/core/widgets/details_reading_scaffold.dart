import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';

class DetailsReadingScaffold extends StatelessWidget {
  const DetailsReadingScaffold({
    super.key,
    required this.appBarTitle,
    required this.headerTitle,
    required this.backgroundAsset,
    required this.fontSize,
    required this.onDecreaseFont,
    required this.onIncreaseFont,
    required this.body,
    this.badgeText,
  });

  final String appBarTitle;
  final String headerTitle;
  final String backgroundAsset;
  final double fontSize;
  final VoidCallback? onDecreaseFont;
  final VoidCallback? onIncreaseFont;
  final Widget body;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        actions: [
          _FontSizeActionButton(
            label: 'A-',
            onPressed: onDecreaseFont,
          ),
          _FontSizeActionButton(
            label: 'A+',
            onPressed: onIncreaseFont,
          ),
          context.horizontalSpace(8),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              backgroundAsset,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 0.95,
                    colors: [
                      ColorsManager.black.withValues(alpha: 0.55),
                      ColorsManager.black.withValues(alpha: 0.78),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: context.edgeInsets(horizontal: 16, top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _OrnamentalHeader(
                    title: headerTitle,
                    badgeText: badgeText,
                  ),
                  context.verticalSpace(8),
                  Expanded(child: body),
                  context.verticalSpace(4),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MushafReadingCard extends StatelessWidget {
  const MushafReadingCard({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: context.edgeInsets(horizontal: 2),
      decoration: BoxDecoration(
        borderRadius: context.borderRadius(all: 22),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF262626).withValues(alpha: 0.84),
            const Color(0xFF1A1A1A).withValues(alpha: 0.90),
          ],
        ),
        border: Border.all(
          color: ColorsManager.gold.withValues(alpha: 0.35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        margin: context.edgeInsets(all: 6),
        padding: context.edgeInsets(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          borderRadius: context.borderRadius(all: 17),
          border: Border.all(
            color: ColorsManager.gold.withValues(alpha: 0.16),
            width: 1,
          ),
        ),
        child: child,
      ),
    );
  }
}

class _OrnamentalHeader extends StatelessWidget {
  const _OrnamentalHeader({
    required this.title,
    this.badgeText,
  });

  final String title;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.edgeInsets(vertical: 2),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                ImageAssets.imgLeftCorner,
                height: context.h(62),
              ),
              Image.asset(
                ImageAssets.imgRightCorner,
                height: context.h(62),
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: ColorsManager.gold,
                  fontSize: context.sp(25),
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (badgeText != null) ...[
                context.verticalSpace(2),
                Container(
                  padding: context.edgeInsets(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: ColorsManager.gold.withValues(alpha: 0.12),
                    borderRadius: context.borderRadius(all: 20),
                    border: Border.all(
                      color: ColorsManager.gold.withValues(alpha: 0.3),
                      width: 0.8,
                    ),
                  ),
                  child: Text(
                    badgeText!,
                    style: TextStyle(
                      color: ColorsManager.gold.withValues(alpha: 0.9),
                      fontSize: context.sp(11),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FontSizeActionButton extends StatelessWidget {
  const _FontSizeActionButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return IconButton(
      onPressed: onPressed,
      visualDensity: VisualDensity.compact,
      tooltip: label == 'A+' ? 'Increase font size' : 'Decrease font size',
      icon: Container(
        padding: context.edgeInsets(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: ColorsManager.gold.withValues(alpha: enabled ? 0.14 : 0.05),
          borderRadius: context.borderRadius(all: 8),
          border: Border.all(
            color: ColorsManager.gold.withValues(alpha: enabled ? 0.4 : 0.15),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: ColorsManager.gold.withValues(alpha: enabled ? 1.0 : 0.35),
            fontSize: context.sp(13),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
