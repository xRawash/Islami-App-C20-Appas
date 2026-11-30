import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/presentation/cubit/hadith_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/presentation/cubit/hadith_state.dart';

class HadithItem extends StatelessWidget {
  const HadithItem({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HadithCubit>()..loadHadith(index),
      child: BlocBuilder<HadithCubit, HadithState>(
        builder: (context, state) {
          final loadedHadith = state is HadithLoaded ? state.hadith : null;
          return InkWell(
            onTap: () {
              if (loadedHadith == null) return;
              Navigator.pushNamed(
                context,
                RoutesManager.hadithDetailsScreen,
                arguments: loadedHadith,
              );
            },
            child: Container(
              padding: context.edgeInsets(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ColorsManager.gold,
                borderRadius: context.borderRadius(all: 16),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            ImageAssets.imgLeftCorner,
                            color: Colors.black,
                          ),
                          Image.asset(
                            ImageAssets.imgRightCorner,
                            color: Colors.black,
                          ),
                        ],
                      ),
                      Text(
                        loadedHadith?.title ?? "",
                        style: TextStyle(
                          fontSize: context.sp(18),
                          fontWeight: FontWeight.w500,
                          color: ColorsManager.black,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: switch (state) {
                      HadithLoading() => const Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.black,
                          ),
                        ),
                      HadithError(message: final msg) => Center(
                          child: Text(
                            msg,
                            style: const TextStyle(color: ColorsManager.black),
                          ),
                        ),
                      HadithLoaded(hadith: final hadith) =>
                        SingleChildScrollView(
                          child: Text(
                            hadith.content,
                            maxLines: 15,
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: context.sp(18),
                              fontWeight: FontWeight.w500,
                              color: ColorsManager.black,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
