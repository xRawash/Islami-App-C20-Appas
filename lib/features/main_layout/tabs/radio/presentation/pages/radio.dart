import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/islami_logo_header.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_state.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/radio_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/radio_state.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/widgets/audio_player_widget.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/widgets/custom_tab_bar.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/widgets/mini_audio_player_bar.dart';

class Radio extends StatelessWidget {
  const Radio({super.key});

  @override
  Widget build(BuildContext context) {
    return const _RadioView();
  }
}

class _RadioView extends StatefulWidget {
  const _RadioView();

  @override
  State<_RadioView> createState() => _RadioViewState();
}

class _RadioViewState extends State<_RadioView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    context.read<RadioCubit>().ensureInitialized();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearchField() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
    }
  }

  String _searchLabel(RadioState state) {
    if (state.selectedTabIndex == 0) return "Search Radio";
    if (state.selectedSura == null) return "Search Sura";
    return "Search Reciter";
  }

  bool _isPlayingItemVisible(RadioState state, String? playingUrl) {
    if (playingUrl == null) return false;
    if (state.selectedTabIndex == 0) {
      return state.filteredRadioChannels
          .any((channel) => channel.url == playingUrl);
    }
    final selectedSura = state.selectedSura;
    if (selectedSura == null) return false;
    final int suraNum = int.tryParse(selectedSura.suraIndex) ?? 1;
    return state.filteredReciters
        .any((reciter) => reciter.getSuraAudioUrl(suraNum) == playingUrl);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RadioCubit, RadioState>(
      listenWhen: (previous, current) =>
          previous.selectedTabIndex != current.selectedTabIndex ||
          previous.selectedSura != current.selectedSura,
      listener: (context, state) {
        _clearSearchField();
      },
      builder: (context, state) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              ImageAssets.radiBg,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Column(
              children: [
                Expanded(
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        children: [
                          const IslamiLogoHeader(),
                          const SizedBox(height: 8),
                          CustomTabBar(
                            selectedIndex: state.selectedTabIndex,
                            onTabChanged: (index) =>
                                context.read<RadioCubit>().changeTab(index),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _searchController,
                            onChanged: (input) => context
                                .read<RadioCubit>()
                                .updateSearchQuery(input),
                            cursorColor: ColorsManager.ofWhite,
                            style: const TextStyle(
                              color: ColorsManager.ofWhite,
                              fontSize: 16,
                            ),
                            decoration: InputDecoration(
                              labelText: _searchLabel(state),
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                color: ColorsManager.gold,
                              ),
                              suffixIcon: state.searchQuery.isNotEmpty
                                  ? IconButton(
                                      onPressed: () {
                                        _clearSearchField();
                                        context
                                            .read<RadioCubit>()
                                            .updateSearchQuery('');
                                      },
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        color: ColorsManager.gold,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Expanded(
                            child: state.selectedTabIndex == 0
                                ? _buildRadioTab(state)
                                : _buildRecitersTab(context, state),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                BlocBuilder<AudioPlayerCubit, AudioPlayerState>(
                  builder: (context, audioState) {
                    if (!audioState.hasActiveAudio ||
                        _isPlayingItemVisible(
                          state,
                          audioState.currentlyPlayingUrl,
                        )) {
                      return const SizedBox.shrink();
                    }
                    return MiniAudioPlayerBar(
                      onTap: () => context
                          .read<AudioPlayerCubit>()
                          .requestNavigateToPlayer(),
                    );
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildRadioTab(RadioState state) {
    if (state.isRadioLoading) {
      return const Center(
        child: CircularProgressIndicator(color: ColorsManager.gold),
      );
    }
    final channels = state.visibleRadioChannels;
    if (channels.isEmpty) {
      return Center(
        child: Text(
          state.searchQuery.isNotEmpty
              ? "No matching radio channels"
              : "No Radio Channels Available",
          style: const TextStyle(color: ColorsManager.gold, fontSize: 18),
        ),
      );
    }
    final bool hasMore = state.hasMoreRadios;
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (hasMore &&
            notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 200) {
          context.read<RadioCubit>().loadMoreRadios();
        }
        return false;
      },
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          if (index == channels.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: ColorsManager.gold,
                    strokeWidth: 2.5,
                  ),
                ),
              ),
            );
          }
          return AudioPlayerWidget(
            name: channels[index].name,
            url: channels[index].url,
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: channels.length + (hasMore ? 1 : 0),
      ),
    );
  }

  Widget _buildRecitersTab(BuildContext context, RadioState state) {
    if (state.selectedSura == null) {
      final suras = state.filteredSuras;
      if (suras.isEmpty) {
        return const Center(
          child: Text(
            "No matching suras",
            style: TextStyle(color: ColorsManager.gold, fontSize: 16),
          ),
        );
      }
      return ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemCount: suras.length,
        separatorBuilder: (context, index) => Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          height: 1,
          color: ColorsManager.ofWhite.withValues(alpha: 0.3),
        ),
        itemBuilder: (context, index) {
          final sura = suras[index];
          return InkWell(
            onTap: () => context.read<RadioCubit>().selectSura(sura),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(ImageAssets.suraNumberFrame),
                      Text(
                        sura.suraIndex,
                        style: const TextStyle(
                          fontSize: 14,
                          color: ColorsManager.ofWhite,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sura.suraNameEn,
                        style: const TextStyle(
                          color: ColorsManager.ofWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${sura.versesNum} Verses",
                        style: TextStyle(
                          color: ColorsManager.ofWhite.withValues(alpha: 0.7),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    sura.suraNameAr,
                    style: const TextStyle(
                      color: ColorsManager.gold,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: ColorsManager.gold,
                    size: 16,
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    final selectedSura = state.selectedSura!;
    final reciters = state.visibleReciters;
    final bool hasMoreReciters = state.hasMoreReciters;
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => context.read<RadioCubit>().clearSelectedSura(),
              icon: const Icon(
                Icons.arrow_back_ios_rounded,
                color: ColorsManager.gold,
              ),
            ),
            Expanded(
              child: Text(
                "Reciters for ${selectedSura.suraNameEn} (${selectedSura.suraNameAr})",
                style: const TextStyle(
                  color: ColorsManager.gold,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: state.isRecitersLoading
              ? const Center(
                  child: CircularProgressIndicator(color: ColorsManager.gold),
                )
              : reciters.isEmpty
                  ? Center(
                      child: Text(
                        state.searchQuery.isNotEmpty
                            ? "No matching reciters"
                            : "No Reciters found for this Sura",
                        style: const TextStyle(
                          color: ColorsManager.gold,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : NotificationListener<ScrollNotification>(
                      onNotification: (notification) {
                        if (hasMoreReciters &&
                            notification.metrics.pixels >=
                                notification.metrics.maxScrollExtent - 200) {
                          context.read<RadioCubit>().loadMoreReciters();
                        }
                        return false;
                      },
                      child: ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        itemCount:
                            reciters.length + (hasMoreReciters ? 1 : 0),
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          if (index == reciters.length) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: ColorsManager.gold,
                                    strokeWidth: 2.5,
                                  ),
                                ),
                              ),
                            );
                          }
                          final reciter = reciters[index];
                          final int suraNum =
                              int.tryParse(selectedSura.suraIndex) ?? 1;
                          final String suraAudioUrl =
                              reciter.getSuraAudioUrl(suraNum);

                          return AudioPlayerWidget(
                            name:
                                "${reciter.name} - ${selectedSura.suraNameAr}",
                            url: suraAudioUrl,
                            sura: selectedSura,
                          );
                        },
                      ),
                    ),
        ),
      ],
    );
  }
}
