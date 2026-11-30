import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/core/widgets/details_reading_scaffold.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/entities/hadith_entity.dart';

class HadithDetailsScreen extends StatefulWidget {
  const HadithDetailsScreen({super.key});

  @override
  State<HadithDetailsScreen> createState() => _HadithDetailsScreenState();
}

class _HadithDetailsScreenState extends State<HadithDetailsScreen> {
  static const double _minFontSize = 16;
  static const double _maxFontSize = 32;

  double _fontSize = 22;

  void _changeFontSize(double delta) {
    setState(() {
      _fontSize = (_fontSize + delta).clamp(_minFontSize, _maxFontSize);
    });
  }

  @override
  Widget build(BuildContext context) {
    final hadith = ModalRoute.of(context)!.settings.arguments as HadithEntity;

    return DetailsReadingScaffold(
      appBarTitle: hadith.title,
      headerTitle: hadith.title,
      badgeText: 'الحديث الشريف',
      backgroundAsset: ImageAssets.hadithDetailsBg,
      fontSize: _fontSize,
      onDecreaseFont:
          _fontSize > _minFontSize ? () => _changeFontSize(-2) : null,
      onIncreaseFont:
          _fontSize < _maxFontSize ? () => _changeFontSize(2) : null,
      body: MushafReadingCard(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Text(
            hadith.content,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: ColorsManager.gold,
              fontSize: context.sp(_fontSize),
              height: 1.85,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
