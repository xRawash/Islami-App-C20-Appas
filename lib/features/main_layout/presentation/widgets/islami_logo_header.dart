import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';

class IslamiLogoHeader extends StatelessWidget {
  const IslamiLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.edgeInsets(top: 12, bottom: 12),
      child: Center(
        child: Image.asset(
          ImageAssets.islamiLogo,
          height: context.h(140),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
