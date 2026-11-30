import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/cubit/quran_cubit.dart';

class SuraItem extends StatelessWidget {
  const SuraItem({super.key, required this.sura});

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
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(ImageAssets.suraNumberFrame),
              Text(
                sura.suraIndex,
                style: TextStyle(
                  fontSize: context.sp(16),
                  color: ColorsManager.ofWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          context.horizontalSpace(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(sura.suraNameEn, style: Theme.of(context).textTheme.titleSmall),
              Text(
                "${sura.versesNum} Verses",
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontSize: context.sp(12)),
              ),
            ],
          ),
          const Spacer(),
          Text(sura.suraNameAr, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
