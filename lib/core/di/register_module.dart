import 'package:audio_service/audio_service.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/data/datasources/islami_audio_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  http.Client get httpClient => http.Client();

  @lazySingleton
  FlutterLocalNotificationsPlugin get localNotificationsPlugin =>
      FlutterLocalNotificationsPlugin();

  @preResolve
  Future<IslamiAudioHandler> get audioHandler =>
      AudioService.init<IslamiAudioHandler>(
        builder: () => IslamiAudioHandler(AudioPlayer()),
        config: const AudioServiceConfig(
          androidNotificationChannelId: 'com.example.quran_app_abbas.audio',
          androidNotificationChannelName: 'Islami Audio Playback',
          androidNotificationOngoing: true,
          androidStopForegroundOnPause: true,
        ),
      );
}
