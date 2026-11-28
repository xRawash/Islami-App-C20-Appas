import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/extensions/context_ex.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/hadith/widgets/hadith_item.dart';

class Hadith extends StatelessWidget {
  const Hadith({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(ImageAssets.hadithTabBg),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(ImageAssets.islamiLogo),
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
    );
  }
}
