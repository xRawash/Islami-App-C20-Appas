import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/sura_details/presentation/cubit/sura_details_cubit.dart';
import 'package:quran_app_abbas/features/sura_details/presentation/cubit/sura_details_state.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sura = ModalRoute.of(context)!.settings.arguments as SuraEntity;
    return BlocProvider(
      create: (_) => getIt<SuraDetailsCubit>()..loadSura(sura.suraIndex),
      child: _SuraDetailsView(sura: sura),
    );
  }
}

class _SuraDetailsView extends StatefulWidget {
  const _SuraDetailsView({required this.sura});

  final SuraEntity sura;

  @override
  State<_SuraDetailsView> createState() => _SuraDetailsViewState();
}

class _SuraDetailsViewState extends State<_SuraDetailsView> {
  late final PageController _pageController;

  bool get _hasBasmala =>
      widget.sura.suraIndex != "1" && widget.sura.suraIndex != "9";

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

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final verseStyle = TextStyle(
      color: ColorsManager.gold,
      fontSize: context.sp(22),
      height: 1.8,
      fontWeight: FontWeight.w500,
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.sura.suraNameEn)),
      body: SafeArea(
        child: Padding(
          padding: context.edgeInsets(horizontal: 16, top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: context.edgeInsets(vertical: 2),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          ImageAssets.imgLeftCorner,
                          height: context.h(62),
                        ),
                        Image.asset(
                          ImageAssets.imgRightCorner,
                          height: context.h(62),
                        ),
                      ],
                    ),
                    Text(
                      widget.sura.suraNameAr,
                      style: TextStyle(
                        color: ColorsManager.gold,
                        fontSize: context.sp(26),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              context.verticalSpace(6),
              Expanded(
                child: BlocBuilder<SuraDetailsCubit, SuraDetailsState>(
                  builder: (context, state) {
                    return switch (state) {
                      SuraDetailsLoading() => const Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.gold,
                          ),
                        ),
                      SuraDetailsError(message: final msg) => Center(
                          child: Text(
                            msg,
                            style: const TextStyle(color: ColorsManager.gold),
                          ),
                        ),
                      SuraDetailsLoaded(
                        pages: final pages,
                        currentPage: final currentPage,
                      ) =>
                        Column(
                          children: [
                            Expanded(
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child: PageView.builder(
                                  controller: _pageController,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: pages.length,
                                  onPageChanged: (index) => context
                                      .read<SuraDetailsCubit>()
                                      .onPageChanged(index),
                                  itemBuilder: (context, index) {
                                    return Container(
                                      margin:
                                          context.edgeInsets(horizontal: 2),
                                      padding: context.edgeInsets(all: 20),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            context.borderRadius(all: 20),
                                        border: Border.all(
                                          color: ColorsManager.gold,
                                          width: 2,
                                        ),
                                        color: ColorsManager.black,
                                      ),
                                      child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            if (_hasBasmala && index == 0) ...[
                                              Center(
                                                child: Text(
                                                  "بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ",
                                                  textAlign: TextAlign.right,
                                                  textDirection:
                                                      TextDirection.rtl,
                                                  style: verseStyle,
                                                ),
                                              ),
                                              context.verticalSpace(12),
                                            ],
                                            Text(
                                              pages[index],
                                              textAlign: TextAlign.right,
                                              textDirection: TextDirection.rtl,
                                              style: verseStyle,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            if (pages.length > 1) ...[
                              context.verticalSpace(4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    padding: context.edgeInsets(all: 4),
                                    onPressed: currentPage < pages.length - 1
                                        ? () => _goToPage(currentPage + 1)
                                        : null,
                                    icon: Icon(
                                      Icons.chevron_left_rounded,
                                      color: currentPage < pages.length - 1
                                          ? ColorsManager.gold
                                          : ColorsManager.gold
                                              .withValues(alpha: 0.3),
                                      size: context.sp(28),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        context.edgeInsets(horizontal: 12),
                                    child: Text(
                                      "${currentPage + 1} / ${pages.length}",
                                      style: TextStyle(
                                        color: ColorsManager.gold,
                                        fontSize: context.sp(16),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    padding: context.edgeInsets(all: 4),
                                    onPressed: currentPage > 0
                                        ? () => _goToPage(currentPage - 1)
                                        : null,
                                    icon: Icon(
                                      Icons.chevron_right_rounded,
                                      color: currentPage > 0
                                          ? ColorsManager.gold
                                          : ColorsManager.gold
                                              .withValues(alpha: 0.3),
                                      size: context.sp(28),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                    };
                  },
                ),
              ),
              context.verticalSpace(4),
              Image.asset(
                ImageAssets.imgBottomDecoration,
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
                height: context.h(68),
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
