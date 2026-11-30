import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/core/utils/dialog_utils.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/islami_logo_header.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/cubit/time_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/cubit/time_state.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/widgets/prayer_times_card.dart';

class Time extends StatelessWidget {
  const Time({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TimeCubit>()..init(),
      child: BlocConsumer<TimeCubit, TimeState>(
        listenWhen: (previous, current) =>
            current.errorMessage != null &&
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.errorMessage != null) {
            DialogUtils.showErrorDialog(
              context: context,
              title: "Connection Error",
              message: state.errorMessage!,
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Image.asset(
                ImageAssets.timeBg,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: context.edgeInsets(horizontal: 16, bottom: 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const IslamiLogoHeader(),
                      PrayerTimesCard(
                        isLoading: state.isLoading,
                        prayerTimes: state.prayerTimes,
                        remainingTimeFormatted: state.remainingTimeFormatted,
                        isNotificationsMuted: state.isNotificationsMuted,
                        onToggleMute: () =>
                            context.read<TimeCubit>().toggleNotificationsMute(),
                      ),
                      context.verticalSpace(20),
                      Text(
                        "Azkar",
                        style: TextStyle(
                          color: ColorsManager.gold,
                          fontSize: context.sp(20),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      context.verticalSpace(12),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.9,
                        ),
                        itemCount: state.azkarCategories.length,
                        itemBuilder: (context, index) {
                          final category = state.azkarCategories[index];
                          return InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                RoutesManager.azkarScreen,
                                arguments: category,
                              );
                            },
                            child: SizedBox(
                              height: context.h(259),
                              width: context.w(185),
                              child: Card(
                                color: ColorsManager.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: context.borderRadius(all: 24),
                                  side: const BorderSide(
                                    width: 2,
                                    color: ColorsManager.gold,
                                  ),
                                ),
                                child: Padding(
                                  padding: context.edgeInsets(all: 12),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Image.asset(
                                          category.imagePath,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      context.verticalSpace(8),
                                      Text(
                                        category.name,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: context.sp(14),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
