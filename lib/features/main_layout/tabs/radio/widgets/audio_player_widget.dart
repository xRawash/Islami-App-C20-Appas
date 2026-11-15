import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/managers/radio_player_manager.dart';

class AudioPlayerWidget extends StatelessWidget {
  const AudioPlayerWidget({super.key, required this.name, required this.url});

  final String name;
  final String url;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: RadioPlayerManager.currentlyPlayingUrlNotifier,
      builder: (context, playingUrl, child) {
        return ValueListenableBuilder<PlayerState>(
          valueListenable: RadioPlayerManager.playerStateNotifier,
          builder: (context, playerState, child) {
            final bool isCurrentStation = playingUrl == url;
            final bool isPlaying =
                isCurrentStation && playerState == PlayerState.playing;

            return ValueListenableBuilder<bool>(
              valueListenable: RadioPlayerManager.isMutedNotifier,
              builder: (context, isMuted, child) {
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
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        Text(
                          name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ColorsManager.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                RadioPlayerManager.play(url);
                              },
                              icon: Icon(
                                isPlaying
                                    ? Icons.pause
                                    : Icons.play_arrow_rounded,
                                size: 40,
                              ),
                              color: ColorsManager.black,
                            ),
                            IconButton(
                              onPressed: () {
                                if (isCurrentStation) {
                                  RadioPlayerManager.toggleMute();
                                }
                              },
                              icon: Icon(
                                (isCurrentStation && isMuted)
                                    ? Icons.volume_off_rounded
                                    : Icons.volume_up_rounded,
                                size: 35,
                              ),
                              color: ColorsManager.black,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
