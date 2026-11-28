import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/islami_logo_header.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/presentation/cubit/sebha_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/presentation/cubit/sebha_state.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Sebha extends StatelessWidget {
  const Sebha({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SebhaCubit>(),
      child: const _SebhaView(),
    );
  }
}

class _SebhaView extends StatefulWidget {
  const _SebhaView();

  @override
  State<_SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<_SebhaView> {
  late final PageController _praisesController;

  @override
  void initState() {
    super.initState();
    _praisesController = PageController();
  }

  @override
  void dispose() {
    _praisesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SebhaCubit, SebhaState>(
      listenWhen: (previous, current) => current.shouldAnimatePage,
      listener: (context, state) {
        if (state.shouldAnimatePage) {
          _praisesController.animateToPage(
            state.currentPageIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      },
      builder: (context, state) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              ImageAssets.sebhaBg,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const IslamiLogoHeader(),
                  const Text(
                    "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: PageView.builder(
                      controller: _praisesController,
                      itemCount: state.praises.length,
                      onPageChanged: (newIndex) =>
                          context.read<SebhaCubit>().onPageChanged(newIndex),
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () => context.read<SebhaCubit>().tapSebha(),
                        behavior: HitTestBehavior.opaque,
                        child: SizedBox(
                          width: context.w(379),
                          height: context.h(460),
                          child: Stack(
                            alignment: Alignment.topCenter,
                            children: [
                              Image.asset(ImageAssets.sebhaHead),
                              Padding(
                                padding: EdgeInsets.only(top: context.h(40)),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    AnimatedRotation(
                                      turns: state.turns,
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.easeOut,
                                      child: Image.asset(ImageAssets.sebhaBody),
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          state.praises[index],
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          "${state.counts[index]}",
                                          style: const TextStyle(
                                            fontSize: 34,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SmoothPageIndicator(
                      controller: _praisesController,
                      count: state.praises.length,
                      effect: const WormEffect(
                        activeDotColor: ColorsManager.gold,
                        dotColor: ColorsManager.ofWhite,
                        dotHeight: 10,
                        dotWidth: 10,
                      ),
                      onDotClicked: (index) {
                        _praisesController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
