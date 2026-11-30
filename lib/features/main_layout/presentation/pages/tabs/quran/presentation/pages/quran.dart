import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/extensions/context_ex.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/islami_logo_header.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/cubit/quran_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/cubit/quran_state.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/widgets/most_recent_list.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/widgets/sura_item.dart';

class Quran extends StatelessWidget {
  const Quran({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<QuranCubit>()..init(),
      child: const _QuranView(),
    );
  }
}

class _QuranView extends StatefulWidget {
  const _QuranView();

  @override
  State<_QuranView> createState() => _QuranViewState();
}

class _QuranViewState extends State<_QuranView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<QuranCubit>().loadMoreSuras();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuranCubit, QuranState>(
      builder: (context, state) {
        return Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(ImageAssets.quranTabBg),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const IslamiLogoHeader(),
                  SizedBox(height: context.getHeight * 0.01),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextField(
                    onChanged: (input) =>
                        context.read<QuranCubit>().filterSuras(input),
                    cursorColor: ColorsManager.ofWhite,
                    style: const TextStyle(
                      color: ColorsManager.ofWhite,
                      fontSize: 18,
                    ),
                    decoration: const InputDecoration(
                      labelText: "Sura name",
                      prefixIcon: ImageIcon(AssetImage(IconAssets.quran)),
                    ),
                  ),
                ),
                SizedBox(height: context.getHeight * 0.02),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MostRecentList(mostRecentSuras: state.mostRecentSuras),
                ),
                Center(child: Text("Suras", style: TextStyle(fontSize: 24, color: ColorsManager.ofWhite),),),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => SuraItem(
                    sura: state.displayedSuras[index],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  separatorBuilder: (context, index) => Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 20,
                    ),
                    width: double.infinity,
                    height: 2,
                    color: ColorsManager.ofWhite,
                  ),
                  itemCount: state.displayedSuras.length,
                ),
                if (state.isLoadingMore)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.gold,
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          ),
        );
      },
    );
  }
}
