import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/hadith/domain/entities/hadith_entity.dart';

class HadithDetailsScreen extends StatelessWidget {
  const HadithDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hadith = ModalRoute.of(context)!.settings.arguments as HadithEntity;
    return Scaffold(
      appBar: AppBar(title: Text(hadith.title)),
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: ScreenUtilPlus().screenHeight -
                kToolbarHeight -
                ScreenUtilPlus().statusBarHeight -
                ScreenUtilPlus().bottomBarHeight,
          ),
          child: IntrinsicHeight(
            child: Padding(
              padding: context.edgeInsets(all: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(ImageAssets.imgLeftCorner),
                      Text(
                        hadith.title,
                        style: TextStyle(
                          color: ColorsManager.gold,
                          fontSize: context.sp(25),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Image.asset(ImageAssets.imgRightCorner),
                    ],
                  ),
                  context.verticalSpace(16),
                  Container(
                    padding: context.edgeInsets(all: 20),
                    decoration: BoxDecoration(
                      borderRadius: context.borderRadius(all: 20),
                      border: Border.all(
                        color: ColorsManager.gold,
                        width: 2,
                      ),
                      color: ColorsManager.black,
                    ),
                    child: Text(
                      hadith.content,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: ColorsManager.gold,
                        fontSize: context.sp(22),
                        height: 1.8,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Spacer(),
                  context.verticalSpace(16),
                  Image.asset(
                    ImageAssets.imgBottomDecoration,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
