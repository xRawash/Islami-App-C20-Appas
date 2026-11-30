import 'dart:typed_data';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

abstract interface class PrayerNotificationDataSource {
  Future<void> schedulePrayerNotifications(PrayerTimesEntity prayerTimes);
  Future<void> cancelAllPrayerNotifications();
}

@LazySingleton(as: PrayerNotificationDataSource)
class PrayerNotificationDataSourceImpl implements PrayerNotificationDataSource {
  static const String _channelId = 'prayer_times_channel';
  static const String _channelName = 'Prayer Times';
  static const String _channelDescription =
      'Notifications with vibration for daily prayer times';

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  PrayerNotificationDataSourceImpl(this._plugin);

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    tz_data.initializeTimeZones();

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _plugin.initialize(settings: initSettings);

    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();

    _initialized = true;
  }

  @override
  Future<void> schedulePrayerNotifications(
    PrayerTimesEntity prayerTimes,
  ) async {
    await _ensureInitialized();
    await _plugin.cancelAll();

    final now = DateTime.now();
    final vibrationPattern = Int64List.fromList([0, 500, 250, 500]);

    final notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.max,
        priority: Priority.high,
        enableVibration: true,
        vibrationPattern: vibrationPattern,
        playSound: true,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    for (int i = 0; i < prayerTimes.prayers.length; i++) {
      final prayer = prayerTimes.prayers[i];
      var scheduledLocal = prayerTimes.parsePrayerDateTime(prayer, now);
      if (scheduledLocal == null) continue;

      if (!scheduledLocal.isAfter(now)) {
        scheduledLocal = scheduledLocal.add(const Duration(days: 1));
      }

      final durationUntilPrayer = scheduledLocal.difference(now);
      final scheduledTz = tz.TZDateTime.now(tz.UTC).add(durationUntilPrayer);

      try {
        await _plugin.zonedSchedule(
          id: i + 1,
          title: 'Prayer Time - ${prayer.name}',
          body: 'It is time for ${prayer.name} prayer (${prayer.time} ${prayer.period})',
          scheduledDate: scheduledTz,
          notificationDetails: notificationDetails,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      } catch (_) {
        await _plugin.zonedSchedule(
          id: i + 1,
          title: 'Prayer Time - ${prayer.name}',
          body: 'It is time for ${prayer.name} prayer (${prayer.time} ${prayer.period})',
          scheduledDate: scheduledTz,
          notificationDetails: notificationDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    }
  }

  @override
  Future<void> cancelAllPrayerNotifications() async {
    await _ensureInitialized();
    await _plugin.cancelAll();
  }
}
