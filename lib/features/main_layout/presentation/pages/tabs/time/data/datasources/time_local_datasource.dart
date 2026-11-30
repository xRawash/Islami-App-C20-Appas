import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/models/azkar_item.dart';
import 'package:quran_app_abbas/models/azkar_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class TimeLocalDataSource {
  Map<String, dynamic>? getCachedPrayerTimes(String todayStr);
  Future<void> cachePrayerTimes(String todayStr, Map<String, dynamic> data);
  List<AzkarCategoryEntity> getAzkarCategories();
  Future<List<AzkarItemEntity>> loadAzkar(String azkarId);
  bool isNotificationsMuted();
  Future<void> setNotificationsMuted(bool muted);
}

@LazySingleton(as: TimeLocalDataSource)
class TimeLocalDataSourceImpl implements TimeLocalDataSource {
  static const String _cachedPrayerTimesKey = 'cached_prayer_times';
  static const String _cachedDateKey = 'cached_prayer_date';
  static const String _notificationsMutedKey = 'prayer_notifications_muted';

  final SharedPreferences _prefs;

  const TimeLocalDataSourceImpl(this._prefs);

  @override
  Map<String, dynamic>? getCachedPrayerTimes(String todayStr) {
    final savedDate = _prefs.getString(_cachedDateKey);
    final savedJson = _prefs.getString(_cachedPrayerTimesKey);
    if (savedDate == todayStr && savedJson != null) {
      return jsonDecode(savedJson) as Map<String, dynamic>;
    }
    return null;
  }

  @override
  Future<void> cachePrayerTimes(
    String todayStr,
    Map<String, dynamic> data,
  ) async {
    await _prefs.setString(_cachedPrayerTimesKey, jsonEncode(data));
    await _prefs.setString(_cachedDateKey, todayStr);
  }

  @override
  List<AzkarCategoryEntity> getAzkarCategories() {
    return AzkarModel.azkarCategories
        .map(
          (m) => AzkarCategoryEntity(
            name: m.name,
            id: m.id,
            imagePath: m.imagePath,
          ),
        )
        .toList();
  }

  @override
  Future<List<AzkarItemEntity>> loadAzkar(String azkarId) async {
    final jsonString =
        await rootBundle.loadString('assets/files/azkar/$azkarId.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList.map((e) {
      final item = AzkarItem.fromJson(e as Map<String, dynamic>);
      return AzkarItemEntity(
        category: item.category,
        initialCount: item.initialCount,
        description: item.description,
        reference: item.reference,
        content: item.content,
      );
    }).toList();
  }

  @override
  bool isNotificationsMuted() {
    return _prefs.getBool(_notificationsMutedKey) ?? false;
  }

  @override
  Future<void> setNotificationsMuted(bool muted) async {
    await _prefs.setBool(_notificationsMutedKey, muted);
  }
}
