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

class _SuraDetailsView extends StatelessWidget {
  const _SuraDetailsView({required this.sura});

  final SuraEntity sura;

  bool get _hasBasmala => sura.suraIndex != "1" && sura.suraIndex != "9";

  List<String> _buildParagraphs(List<String> verses, {int chunkSize = 10}) {
    final List<String> paragraphs = [];
    for (int i = 0; i < verses.length; i += chunkSize) {
      final end = (i + chunkSize < verses.length) ? i + chunkSize : verses.length;
      paragraphs.add(verses.sublist(i, end).join(' '));
    }
    return paragraphs;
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
      appBar: AppBar(title: Text(sura.suraNameEn)),
      body: BlocBuilder<SuraDetailsCubit, SuraDetailsState>(
        builder: (context, state) {
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: context.edgeInsets(
                  left: 16,
                  right: 16,
                  top: 24,
                  bottom: 16,
                ),
                sliver: SliverToBoxAdapter(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(ImageAssets.imgLeftCorner),
                          Image.asset(ImageAssets.imgRightCorner),
                        ],
                      ),
                      Text(
                        sura.suraNameAr,
                        style: TextStyle(
                          color: ColorsManager.gold,
                          fontSize: context.sp(26),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ...switch (state) {
                SuraDetailsLoading() => [
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: context.h(300),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.gold,
                          ),
                        ),
                      ),
                    ),
                  ],
                SuraDetailsError(message: final msg) => [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: context.edgeInsets(all: 16),
                        child: Center(
                          child: Text(
                            msg,
                            style: const TextStyle(color: ColorsManager.gold),
                          ),
                        ),
                      ),
                    ),
                  ],
                SuraDetailsLoaded(verses: final verses) => () {
                    final paragraphs = _buildParagraphs(verses);
                    return [
                      SliverPadding(
                        padding: context.edgeInsets(horizontal: 16),
                        sliver: DecoratedSliver(
                          decoration: BoxDecoration(
                            borderRadius: context.borderRadius(all: 20),
                            border: Border.all(
                              color: ColorsManager.gold,
                              width: 2,
                            ),
                            color: ColorsManager.black,
                          ),
                          sliver: SliverPadding(
                            padding: context.edgeInsets(all: 20),
                            sliver: SliverList.builder(
                              itemCount:
                                  paragraphs.length + (_hasBasmala ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (_hasBasmala && index == 0) {
                                  return Padding(
                                    padding: context.edgeInsets(bottom: 16),
                                    child: Center(
                                      child: Text(
                                        "بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ",
                                        textAlign: TextAlign.right,
                                        textDirection: TextDirection.rtl,
                                        style: verseStyle,
                                      ),
                                    ),
                                  );
                                }
                                final paragraphIndex =
                                    _hasBasmala ? index - 1 : index;
                                return Text(
                                  paragraphs[paragraphIndex],
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                  style: verseStyle,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ];
                  }(),
              },
              SliverFillRemaining(
                hasScrollBody: false,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: context.edgeInsets(
                      left: 16,
                      right: 16,
                      top: 16,
                      bottom: 16,
                    ),
                    child: Image.asset(
                      ImageAssets.imgBottomDecoration,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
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
