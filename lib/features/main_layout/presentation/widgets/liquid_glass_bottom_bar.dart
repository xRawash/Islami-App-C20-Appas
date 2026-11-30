import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/domain/entities/nav_tab_entity.dart';

class LiquidGlassBottomBar extends StatelessWidget {
  const LiquidGlassBottomBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<NavTabEntity> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Padding(
        padding: context.edgeInsets(horizontal: 16, bottom: 10),
        child: LiquidStretch(
          child: LiquidGlassLayer(
            settings: LiquidGlassSettings.ios27Clear(tintAmount: 0.15),
            defaultAppearance: LiquidGlassAppearance.ios27Clear(
              tint: ColorsManager.black.withValues(alpha: 0.5),
            ),
            child: LiquidGlass(
              shape: LiquidRoundedSuperellipse(borderRadius: context.r(30)),
              shadows: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  offset: const Offset(0, 6),
                  blurRadius: 18,
                ),
              ],
              child: GlassGlowLayer(
                child: SizedBox(
                  height: context.h(64),
                  child: Padding(
                    padding: context.edgeInsets(horizontal: 6, vertical: 6),
                    child: Row(
                      children: [
                        for (int i = 0; i < tabs.length; i++)
                          Expanded(
                            child: _LiquidGlassNavItem(
                              tab: tabs[i],
                              isSelected: selectedIndex == i,
                              onTap: () => onTap(i),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LiquidGlassNavItem extends StatelessWidget {
  const _LiquidGlassNavItem({
    required this.tab,
    required this.isSelected,
    required this.onTap,
  });

  final NavTabEntity tab;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassGlow(
      glowColor: ColorsManager.gold.withValues(alpha: 0.28),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: context.edgeInsets(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: isSelected
                ? ColorsManager.gold.withValues(alpha: 0.22)
                : Colors.transparent,
            borderRadius: context.borderRadius(all: 24),
            border: isSelected
                ? Border.all(
                    color: ColorsManager.gold.withValues(alpha: 0.55),
                    width: 1,
                  )
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              ImageIcon(
                AssetImage(tab.iconPath),
                size: context.sp(isSelected ? 22 : 24),
                color: isSelected
                    ? ColorsManager.gold
                    : ColorsManager.ofWhite.withValues(alpha: 0.72),
              ),
              if (isSelected) ...[
                context.verticalSpace(2),
                Text(
                  tab.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ColorsManager.ofWhite,
                    fontSize: context.sp(11),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
