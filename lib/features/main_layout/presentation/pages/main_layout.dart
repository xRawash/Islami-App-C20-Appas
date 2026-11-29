import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/cubit/main_layout_state.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/hadith/presentation/pages/hadith.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/quran/presentation/pages/quran.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_state.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/radio_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/pages/radio.dart'
    as my_radio;
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/widgets/mini_audio_player_bar.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/presentation/pages/sebha.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/time/presentation/pages/time.dart';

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
          context
              .read<RadioCubit>()
              .openPlayingSource(audioState.currentlyPlayingSura);
          context.read<MainLayoutCubit>().changeTab(3);
        },
        child: BlocBuilder<MainLayoutCubit, MainLayoutState>(
          builder: (context, state) {
            return Scaffold(
              body: _tabs[state.selectedIndex],
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (state.selectedIndex != 3)
                    MiniAudioPlayerBar(
                      onTap: () => context
                          .read<AudioPlayerCubit>()
                          .requestNavigateToPlayer(),
                    ),
                  BottomNavigationBar(
                    currentIndex: state.selectedIndex,
                    onTap: (index) =>
                        context.read<MainLayoutCubit>().changeTab(index),
                    items: [
                      for (int i = 0; i < state.navTabs.length; i++)
                        BottomNavigationBarItem(
                          icon: _buildIcon(
                            context: context,
                            icon: state.navTabs[i].iconPath,
                            isSelected: state.selectedIndex == i,
                          ),
                          label: state.navTabs[i].label,
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildIcon({
    required BuildContext context,
    required bool isSelected,
    required String icon,
  }) {
    return isSelected
        ? Container(
            padding: context.edgeInsets(vertical: 6, horizontal: 20),
            decoration: BoxDecoration(
              color: ColorsManager.black.withValues(alpha: 0.5),
              borderRadius: context.borderRadius(all: 66),
            ),
            child: ImageIcon(AssetImage(icon)),
          )
        : ImageIcon(AssetImage(icon));
  }
}
