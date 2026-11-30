import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';

abstract interface class TimeRepository {
  Future<Result<PrayerTimesEntity>> getPrayerTimes();
  List<AzkarCategoryEntity> getAzkarCategories();
  Future<Result<List<AzkarItemEntity>>> loadAzkar(String azkarId);
  bool isNotificationsMuted();
  Future<Result<void>> setNotificationsMuted({
    required bool muted,
    PrayerTimesEntity? prayerTimes,
  });
  Future<Result<void>> schedulePrayerNotifications(
    PrayerTimesEntity prayerTimes,
  );
}
