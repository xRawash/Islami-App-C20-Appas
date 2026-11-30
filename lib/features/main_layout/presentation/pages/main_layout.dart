import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/cubit/main_layout_state.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/widgets/liquid_glass_bottom_bar.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/presentation/pages/hadith.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/pages/quran.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_state.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/radio_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/radio_state.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/pages/radio.dart'
    as my_radio;
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/widgets/mini_audio_player_bar.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/presentation/pages/sebha.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/pages/time.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  static const List<Widget> _tabs = [
    Quran(),
    Hadith(),
    Sebha(),
    my_radio.Radio(),
    Time(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<MainLayoutCubit>()),
        BlocProvider(create: (_) => getIt<RadioCubit>()),
      ],
      child: BlocListener<AudioPlayerCubit, AudioPlayerState>(
        listenWhen: (previous, current) =>
            previous.navigationRequestId != current.navigationRequestId,
        listener: (context, audioState) {
          context.read<RadioCubit>().openPlayingSource(
                audioState.currentlyPlayingSura,
                reciterName: audioState.currentlyPlayingReciterName,
              );
          context.read<MainLayoutCubit>().changeTab(3);
        },
        child: BlocBuilder<MainLayoutCubit, MainLayoutState>(
          builder: (context, state) {
            return Scaffold(
              body: Stack(
                children: [
                  Positioned.fill(child: _tabs[state.selectedIndex]),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BlocBuilder<AudioPlayerCubit, AudioPlayerState>(
                          builder: (context, audioState) {
                            if (!audioState.hasActiveAudio) {
                              return const SizedBox.shrink();
                            }
                            if (state.selectedIndex == 3) {
                              return BlocBuilder<RadioCubit, RadioState>(
                                builder: (context, radioState) {
                                  if (radioState.isPlayingItemVisible(
                                    audioState.currentlyPlayingUrl,
                                  )) {
                                    return const SizedBox.shrink();
                                  }
                                  return _buildFloatingMiniPlayer(context);
                                },
                              );
                            }
                            return _buildFloatingMiniPlayer(context);
                          },
                        ),
                        LiquidGlassBottomBar(
                          tabs: state.navTabs,
                          selectedIndex: state.selectedIndex,
                          onTap: (index) =>
                              context.read<MainLayoutCubit>().changeTab(index),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFloatingMiniPlayer(BuildContext context) {
    return Padding(
      padding: context.edgeInsets(horizontal: 16, bottom: 8),
      child: ClipRRect(
        borderRadius: context.borderRadius(all: 16),
        child: MiniAudioPlayerBar(
          onTap: () =>
              context.read<AudioPlayerCubit>().requestNavigateToPlayer(),
        ),
      ),
    );
  }
}
