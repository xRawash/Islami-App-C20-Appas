import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/islami_logo_header.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/presentation/cubit/sebha_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/presentation/cubit/sebha_state.dart';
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

  Future<void> _showAddPraiseDialog(BuildContext context) async {
    final cubit = context.read<SebhaCubit>();
    final String? enteredText = await showDialog<String>(
      context: context,
      builder: (_) => const _AddPraiseDialog(),
    );

    if (enteredText != null && enteredText.trim().isNotEmpty) {
      await cubit.addPraise(enteredText);
    }
  }

  Future<void> _confirmDeletePraise(
    BuildContext context,
    String praiseText,
  ) async {
    final cubit = context.read<SebhaCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: ColorsManager.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: ColorsManager.gold, width: 2),
          ),
          title: const Text(
            "Delete Praise",
            style: TextStyle(
              color: ColorsManager.gold,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete "$praiseText"?',
            style: const TextStyle(color: ColorsManager.ofWhite),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                "Cancel",
                style: TextStyle(color: ColorsManager.ofWhite),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                "Delete",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      await cubit.deleteCurrentPraise();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SebhaCubit, SebhaState>(
      listenWhen: (previous, current) => current.shouldAnimatePage,
      listener: (context, state) {
        if (state.shouldAnimatePage && _praisesController.hasClients) {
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
                                    Padding(
                                      padding:
                                          context.edgeInsets(horizontal: 48),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            state.praises[index].text,
                                            textAlign: TextAlign.center,
                                            textDirection: TextDirection.rtl,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 26,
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
                    padding: EdgeInsets.only(
                      left: context.w(16),
                      right: context.w(16),
                      top: context.h(12),
                      bottom: context.h(84),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: state.currentCount > 0
                                  ? () => context
                                      .read<SebhaCubit>()
                                      .resetCurrentCount()
                                  : null,
                              tooltip: "Reset counter",
                              style: IconButton.styleFrom(
                                backgroundColor:
                                    ColorsManager.black.withValues(alpha: 0.6),
                                disabledBackgroundColor:
                                    ColorsManager.black.withValues(alpha: 0.3),
                                side: BorderSide(
                                  color: state.currentCount > 0
                                      ? ColorsManager.gold
                                      : ColorsManager.gold
                                          .withValues(alpha: 0.35),
                                  width: 1.5,
                                ),
                              ),
                              icon: Icon(
                                Icons.refresh_rounded,
                                color: state.currentCount > 0
                                    ? ColorsManager.gold
                                    : ColorsManager.gold.withValues(alpha: 0.4),
                              ),
                            ),
                            if (state.canDeleteCurrent) ...[
                              context.horizontalSpace(8),
                              IconButton(
                                onPressed: () => _confirmDeletePraise(
                                  context,
                                  state.praises[state.currentPageIndex].text,
                                ),
                                tooltip: "Delete custom praise",
                                style: IconButton.styleFrom(
                                  backgroundColor: ColorsManager.black
                                      .withValues(alpha: 0.6),
                                  side: const BorderSide(
                                    color: Colors.redAccent,
                                    width: 1.5,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (state.praises.isNotEmpty)
                          Flexible(
                            child: SmoothPageIndicator(
                              controller: _praisesController,
                              count: state.praises.length,
                              effect: const ScrollingDotsEffect(
                                activeDotColor: ColorsManager.gold,
                                dotColor: ColorsManager.ofWhite,
                                dotHeight: 10,
                                dotWidth: 10,
                                maxVisibleDots: 7,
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
                        IconButton(
                          onPressed: () => _showAddPraiseDialog(context),
                          tooltip: "Add custom praise",
                          style: IconButton.styleFrom(
                            backgroundColor:
                                ColorsManager.black.withValues(alpha: 0.6),
                            side: const BorderSide(
                              color: ColorsManager.gold,
                              width: 1.5,
                            ),
                          ),
                          icon: const Icon(
                            Icons.add_rounded,
                            color: ColorsManager.gold,
                          ),
                        ),
                      ],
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

class _AddPraiseDialog extends StatefulWidget {
  const _AddPraiseDialog();

  @override
  State<_AddPraiseDialog> createState() => _AddPraiseDialogState();
}

class _AddPraiseDialogState extends State<_AddPraiseDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorsManager.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: ColorsManager.gold, width: 2),
      ),
      title: const Text(
        "Add Praise",
        style: TextStyle(
          color: ColorsManager.gold,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textDirection: TextDirection.rtl,
        cursorColor: ColorsManager.gold,
        style: const TextStyle(color: ColorsManager.ofWhite, fontSize: 18),
        decoration: const InputDecoration(
          labelText: "Enter your praise",
        ),
        onSubmitted: (value) => Navigator.pop(context, value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            "Cancel",
            style: TextStyle(color: ColorsManager.ofWhite),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text(
            "Add",
            style: TextStyle(
              color: ColorsManager.gold,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
