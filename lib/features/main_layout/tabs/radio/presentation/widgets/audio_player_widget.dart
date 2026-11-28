import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_state.dart';

class AudioPlayerWidget extends StatelessWidget {
  const AudioPlayerWidget({super.key, required this.name, required this.url});

  final String name;
  final String url;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.h(133),
      width: context.w(390),
      child: BlocBuilder<AudioPlayerCubit, AudioPlayerState>(
        builder: (context, state) {
          final bool isCurrentStation = state.currentlyPlayingUrl == url;
          final bool isPlaying =
              isCurrentStation && state.playerState == PlayerState.playing;

          return Container(
            decoration: BoxDecoration(
              color: ColorsManager.gold,
              image: isPlaying
                  ? const DecorationImage(
                      image: AssetImage(ImageAssets.audioOn),
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.bottomCenter,
                    )
                  : const DecorationImage(
                      image: AssetImage(ImageAssets.audioOff),
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.bottomCenter,
                    ),
              borderRadius: context.borderRadius(all: 20),
            ),
            child: Padding(
              padding: context.edgeInsets(all: 16),
              child: Column(
                children: [
                  context.verticalSpace(12),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.sp(20),
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.black,
                    ),
                  ),
                  context.verticalSpace(8),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            context
                                .read<AudioPlayerCubit>()
                                .playOrPause(url: url, title: name);
                          },
                          icon: Icon(
                            isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                            size: context.sp(40),
                          ),
                          color: ColorsManager.black,
                        ),
                        IconButton(
                          onPressed: () {
                            if (isCurrentStation) {
                              context.read<AudioPlayerCubit>().toggleMute();
                            }
                          },
                          icon: Icon(
                            (isCurrentStation && state.isMuted)
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            size: context.sp(35),
                          ),
                          color: ColorsManager.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
