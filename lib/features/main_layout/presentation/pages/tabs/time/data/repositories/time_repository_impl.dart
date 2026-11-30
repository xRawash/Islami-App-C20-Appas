import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/exceptions.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/data/datasources/prayer_notification_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/data/datasources/time_local_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/data/datasources/time_remote_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';
import 'package:quran_app_abbas/models/prayer_times_model.dart';

@LazySingleton(as: TimeRepository)
class TimeRepositoryImpl implements TimeRepository {
  final TimeRemoteDataSource _remoteDataSource;
  final TimeLocalDataSource _localDataSource;
  final PrayerNotificationDataSource _notificationDataSource;

  const TimeRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._notificationDataSource,
  );

  @override
  Future<Result<PrayerTimesEntity>> getPrayerTimes() async {
    try {
      final todayStr = DateTime.now().toIso8601String().substring(0, 10);
      final cachedJson = _localDataSource.getCachedPrayerTimes(todayStr);

      final Map<String, dynamic> data;
      if (cachedJson != null) {
        data = cachedJson;
      } else {
        data = await _remoteDataSource.fetchPrayerTimesJson();
        await _localDataSource.cachePrayerTimes(todayStr, data);
      }

      final model = PrayerTimesModel.fromJson(data);
      return Success(
        PrayerTimesEntity(
          gregorianDate: model.gregorianDate,
          weekday: model.weekday,
          hijriDate: model.hijriDate,
          prayers: model.prayers
              .map(
                (p) => PrayerItemEntity(
                  name: p.name,
                  time: p.time,
                  period: p.period,
                ),
              )
              .toList(),
        ),
      );
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message));
    } catch (_) {
      return const Error(
        ServerFailure(
          "Unable to fetch prayer times. Please check your internet connection.",
        ),
      );
    }
  }

  @override
  List<AzkarCategoryEntity> getAzkarCategories() {
    return _localDataSource.getAzkarCategories();
  }

  @override
  Future<Result<List<AzkarItemEntity>>> loadAzkar(String azkarId) async {
    try {
      final items = await _localDataSource.loadAzkar(azkarId);
      return Success(items);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  bool isNotificationsMuted() {
    return _localDataSource.isNotificationsMuted();
  }

  @override
  Future<Result<void>> setNotificationsMuted({
    required bool muted,
    PrayerTimesEntity? prayerTimes,
  }) async {
    try {
      await _localDataSource.setNotificationsMuted(muted);
      if (muted) {
        await _notificationDataSource.cancelAllPrayerNotifications();
      } else if (prayerTimes != null) {
        await _notificationDataSource.schedulePrayerNotifications(prayerTimes);
      }
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> schedulePrayerNotifications(
    PrayerTimesEntity prayerTimes,
  ) async {
    try {
      await _notificationDataSource.schedulePrayerNotifications(prayerTimes);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
