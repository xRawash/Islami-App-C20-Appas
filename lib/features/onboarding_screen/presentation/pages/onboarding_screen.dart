import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/features/onboarding_screen/presentation/cubit/onboarding_cubit.dart';
import 'package:quran_app_abbas/features/onboarding_screen/presentation/cubit/onboarding_state.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OnboardingCubit>(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listenWhen: (previous, current) =>
          !previous.isCompleted && current.isCompleted,
      listener: (context, state) {
        if (state.isCompleted) {
          Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
        }
      },
      builder: (context, state) {
        final pages = state.pages;
        final selectedIndex = state.currentIndex;

        return Scaffold(
          body: Padding(
            padding: context.edgeInsets(top: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: Image.asset(ImageAssets.islamiLogo)),
                context.verticalSpace(16),
                Expanded(
                  flex: 9,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: pages.length,
                    onPageChanged: (newIndex) {
                      context.read<OnboardingCubit>().onPageChanged(newIndex);
                    },
                    itemBuilder: (context, index) => Column(
                      children: [
                        Expanded(child: Image.asset(pages[index].imagePath)),
                        context.verticalSpace(10),
                        Text(
                          pages[index].label ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontSize: context.sp(24)),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                        context.verticalSpace(16),
                        Text(
                          pages[index].description ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: context.sp(16)),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: context.edgeInsets(horizontal: 16, vertical: 8),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        if (selectedIndex != 0)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: () {
                                _pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              },
                              style: TextButton.styleFrom(
                                overlayColor: ColorsManager.white,
                              ),
                              child: Text(
                                "Back",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                        SmoothPageIndicator(
                          controller: _pageController,
                          count: pages.length,
                          onDotClicked: (index) {
                            _pageController.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          effect: WormEffect(
                            dotHeight: context.h(7),
                            dotWidth: context.w(7),
                            dotColor: ColorsManager.ofWhite,
                            activeDotColor: ColorsManager.gold,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: selectedIndex != pages.length - 1
                              ? TextButton(
                                  onPressed: () {
                                    _pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    overlayColor: ColorsManager.white,
                                  ),
                                  child: Text(
                                    "Next",
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                )
                              : TextButton(
                                  onPressed: () {
                                    context
                                        .read<OnboardingCubit>()
                                        .finishOnboarding();
                                  },
                                  style: TextButton.styleFrom(
                                    overlayColor: ColorsManager.white,
                                  ),
                                  child: Text(
                                    "Finish",
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
