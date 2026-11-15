import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/hadith/hadith.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/radio.dart' as my_radio;
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/sebha.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/time/time.dart';

import 'tabs/quran/quran.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final List<Widget> tabs = const [
    Quran(),
    Hadith(),
    Sebha(),
    my_radio.Radio(),
    Time(),
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar,
    );
  }

  void _onTab(int tappedIndex) {
    setState(() {
      selectedIndex = tappedIndex;
    });
  }

  Widget get _buildBottomNavBar => BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: _onTab,
        items: [
          BottomNavigationBarItem(
            icon: _buildIcon(context: context, icon: IconAssets.quran, isSelected: selectedIndex == 0),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(context: context, icon: IconAssets.hadith, isSelected: selectedIndex == 1),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(context: context, icon: IconAssets.sebha, isSelected: selectedIndex == 2),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(context: context, icon: IconAssets.radio, isSelected: selectedIndex == 3),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(context: context, icon: IconAssets.time, isSelected: selectedIndex == 4),
            label: "Time",
          ),
        ],
      );

  Widget _buildIcon({required BuildContext context, required bool isSelected, required String icon}) {
    return isSelected
        ? Container(
            padding: context.edgeInsets(vertical: 6, horizontal: 20),
            decoration: BoxDecoration(
              color: ColorsManager.black.withValues(alpha: 0.5),
              borderRadius: context.borderRadius(all: 66),
            ),
            child: ImageIcon(AssetImage(icon)),
          )
        : ImageIcon(AssetImage(icon));
  }
}
