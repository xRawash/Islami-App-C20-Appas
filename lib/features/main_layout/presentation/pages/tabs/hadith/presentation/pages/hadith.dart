import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/islami_logo_header.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/presentation/widgets/hadith_item.dart';

class Hadith extends StatelessWidget {
  const Hadith({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(ImageAssets.hadithTabBg),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const IslamiLogoHeader(),
            Expanded(
              child: CarouselSlider.builder(
                itemCount: 50,
                itemBuilder: (context, index, realIndex) {
                  return HadithItem(index: index + 1);
                },
                options: CarouselOptions(
                  height: context.h(618),
                  viewportFraction: 0.7,
                  enlargeFactor: 0.2,
                  enableInfiniteScroll: false,
                  enlargeCenterPage: true,
                  autoPlayAnimationDuration: const Duration(milliseconds: 300),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
