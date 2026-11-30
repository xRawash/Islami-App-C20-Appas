import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: selectedIndex,
      child: Container(
        decoration: BoxDecoration(
          color: ColorsManager.black.withValues(alpha: 0.5),
          borderRadius: context.borderRadius(all: 12),
        ),
        child: TabBar(
          tabs: const [
            Tab(text: "Radio"),
            Tab(text: "Reciters"),
          ],
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: context.sp(16),
          ),
          labelColor: ColorsManager.black,
          unselectedLabelColor: ColorsManager.ofWhite,
          indicator: BoxDecoration(
            color: ColorsManager.gold,
            borderRadius: context.borderRadius(all: 12),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          onTap: onTabChanged,
        ),
      ),
    );
  }
}
