import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/cubit/quran_cubit.dart';

class MostRecentItem extends StatelessWidget {
  const MostRecentItem({super.key, required this.sura});

  final SuraEntity sura;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final cubit = context.read<QuranCubit>();
        await cubit.saveSuraAsRecent(sura.suraIndex);
        if (context.mounted) {
          await Navigator.pushNamed(
            context,
            RoutesManager.suraDetailsScreen,
            arguments: sura,
          );
          cubit.refreshMostRecent();
        }
      },
      child: Container(
        width: context.w(283),
        height: context.h(150),
        padding: context.edgeInsets(vertical: 12, horizontal: 17),
        decoration: BoxDecoration(
          color: ColorsManager.gold,
          borderRadius: context.borderRadius(all: 20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    sura.suraNameEn,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                Expanded(
                  child: Text(
                    sura.suraNameAr,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                Expanded(
                  child: Text(
                    sura.versesNum,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
              ],
            ),
            Expanded(child: Image.asset(ImageAssets.mostRecentCardImage)),
          ],
        ),
      ),
    );
  }
}
