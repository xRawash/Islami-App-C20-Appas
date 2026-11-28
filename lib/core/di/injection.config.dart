// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    as _i163;
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/main_layout/data/datasources/main_layout_local_datasource.dart'
    as _i869;
import '../../features/main_layout/data/repositories/main_layout_repository_impl.dart'
    as _i241;
import '../../features/main_layout/domain/repositories/main_layout_repository.dart'
    as _i430;
import '../../features/main_layout/domain/usecases/get_nav_tabs_usecase.dart'
    as _i512;
import '../../features/main_layout/presentation/cubit/main_layout_cubit.dart'
    as _i476;
import '../../features/main_layout/tabs/hadith/data/datasources/hadith_local_datasource.dart'
    as _i978;
import '../../features/main_layout/tabs/hadith/data/repositories/hadith_repository_impl.dart'
    as _i568;
import '../../features/main_layout/tabs/hadith/domain/repositories/hadith_repository.dart'
    as _i264;
import '../../features/main_layout/tabs/hadith/domain/usecases/load_hadith_usecase.dart'
    as _i277;
import '../../features/main_layout/tabs/hadith/presentation/cubit/hadith_cubit.dart'
    as _i238;
import '../../features/main_layout/tabs/quran/data/datasources/quran_local_datasource.dart'
    as _i509;
import '../../features/main_layout/tabs/quran/data/repositories/quran_repository_impl.dart'
    as _i5;
import '../../features/main_layout/tabs/quran/domain/repositories/quran_repository.dart'
    as _i723;
import '../../features/main_layout/tabs/quran/domain/usecases/get_most_recent_suras_usecase.dart'
    as _i210;
import '../../features/main_layout/tabs/quran/domain/usecases/get_suras_usecase.dart'
    as _i292;
import '../../features/main_layout/tabs/quran/domain/usecases/save_most_recent_sura_usecase.dart'
    as _i211;
import '../../features/main_layout/tabs/quran/presentation/cubit/quran_cubit.dart'
    as _i1044;
import '../../features/main_layout/tabs/radio/data/datasources/islami_audio_handler.dart'
    as _i722;
import '../../features/main_layout/tabs/radio/data/datasources/radio_remote_datasource.dart'
    as _i643;
import '../../features/main_layout/tabs/radio/data/repositories/radio_repository_impl.dart'
    as _i7;
import '../../features/main_layout/tabs/radio/domain/repositories/radio_repository.dart'
    as _i84;
import '../../features/main_layout/tabs/radio/domain/usecases/get_radio_channels_usecase.dart'
    as _i605;
import '../../features/main_layout/tabs/radio/domain/usecases/get_reciters_for_sura_usecase.dart'
    as _i763;
import '../../features/main_layout/tabs/radio/presentation/cubit/audio_player_cubit.dart'
    as _i375;
import '../../features/main_layout/tabs/radio/presentation/cubit/radio_cubit.dart'
    as _i725;
import '../../features/main_layout/tabs/sebha/data/datasources/sebha_local_datasource.dart'
    as _i850;
import '../../features/main_layout/tabs/sebha/data/repositories/sebha_repository_impl.dart'
    as _i208;
import '../../features/main_layout/tabs/sebha/domain/repositories/sebha_repository.dart'
    as _i749;
import '../../features/main_layout/tabs/sebha/domain/usecases/add_praise_usecase.dart'
    as _i477;
import '../../features/main_layout/tabs/sebha/domain/usecases/delete_praise_usecase.dart'
    as _i625;
import '../../features/main_layout/tabs/sebha/domain/usecases/get_praises_usecase.dart'
    as _i567;
import '../../features/main_layout/tabs/sebha/presentation/cubit/sebha_cubit.dart'
    as _i754;
import '../../features/main_layout/tabs/time/data/datasources/prayer_notification_datasource.dart'
    as _i336;
import '../../features/main_layout/tabs/time/data/datasources/time_local_datasource.dart'
    as _i220;
import '../../features/main_layout/tabs/time/data/datasources/time_remote_datasource.dart'
    as _i1017;
import '../../features/main_layout/tabs/time/data/repositories/time_repository_impl.dart'
    as _i417;
import '../../features/main_layout/tabs/time/domain/repositories/time_repository.dart'
    as _i550;
import '../../features/main_layout/tabs/time/domain/usecases/get_azkar_categories_usecase.dart'
    as _i737;
import '../../features/main_layout/tabs/time/domain/usecases/get_notifications_muted_usecase.dart'
    as _i465;
import '../../features/main_layout/tabs/time/domain/usecases/get_prayer_times_usecase.dart'
    as _i772;
import '../../features/main_layout/tabs/time/domain/usecases/load_azkar_usecase.dart'
    as _i724;
import '../../features/main_layout/tabs/time/domain/usecases/schedule_prayer_notifications_usecase.dart'
    as _i403;
import '../../features/main_layout/tabs/time/domain/usecases/toggle_notifications_muted_usecase.dart'
    as _i851;
import '../../features/main_layout/tabs/time/presentation/cubit/azkar_cubit.dart'
    as _i422;
import '../../features/main_layout/tabs/time/presentation/cubit/time_cubit.dart'
    as _i599;
import '../../features/onboarding_screen/data/datasources/onboarding_local_datasource.dart'
    as _i679;
import '../../features/onboarding_screen/data/repositories/onboarding_repository_impl.dart'
    as _i348;
import '../../features/onboarding_screen/domain/repositories/onboarding_repository.dart'
    as _i561;
import '../../features/onboarding_screen/domain/usecases/complete_onboarding_usecase.dart'
    as _i962;
import '../../features/onboarding_screen/domain/usecases/get_onboarding_pages_usecase.dart'
    as _i299;
import '../../features/onboarding_screen/presentation/cubit/onboarding_cubit.dart'
    as _i482;
import '../../features/splash_animation/data/datasources/splash_local_datasource.dart'
    as _i856;
import '../../features/splash_animation/data/repositories/splash_repository_impl.dart'
    as _i424;
import '../../features/splash_animation/domain/repositories/splash_repository.dart'
    as _i193;
import '../../features/splash_animation/domain/usecases/check_onboarding_status_usecase.dart'
    as _i706;
import '../../features/splash_animation/presentation/cubit/splash_cubit.dart'
    as _i558;
import '../../features/sura_details/data/datasources/sura_details_local_datasource.dart'
    as _i675;
import '../../features/sura_details/data/repositories/sura_details_repository_impl.dart'
    as _i947;
import '../../features/sura_details/domain/repositories/sura_details_repository.dart'
    as _i999;
import '../../features/sura_details/domain/usecases/load_sura_verses_usecase.dart'
    as _i499;
import '../../features/sura_details/presentation/cubit/sura_details_cubit.dart'
    as _i164;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    await gh.factoryAsync<_i722.IslamiAudioHandler>(
      () => registerModule.audioHandler,
      preResolve: true,
    );
    gh.lazySingleton<_i519.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i163.FlutterLocalNotificationsPlugin>(
      () => registerModule.localNotificationsPlugin,
    );
    gh.lazySingleton<_i978.HadithLocalDataSource>(
      () => const _i978.HadithLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i675.SuraDetailsLocalDataSource>(
      () => const _i675.SuraDetailsLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i264.HadithRepository>(
      () => _i568.HadithRepositoryImpl(gh<_i978.HadithLocalDataSource>()),
    );
    gh.lazySingleton<_i869.MainLayoutLocalDataSource>(
      () => const _i869.MainLayoutLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i643.RadioRemoteDataSource>(
      () => _i643.RadioRemoteDataSourceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i220.TimeLocalDataSource>(
      () => _i220.TimeLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i375.AudioPlayerCubit>(
      () => _i375.AudioPlayerCubit(gh<_i722.IslamiAudioHandler>()),
    );
    gh.lazySingleton<_i1017.TimeRemoteDataSource>(
      () => _i1017.TimeRemoteDataSourceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i999.SuraDetailsRepository>(
      () => _i947.SuraDetailsRepositoryImpl(
        gh<_i675.SuraDetailsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i277.LoadHadithUseCase>(
      () => _i277.LoadHadithUseCase(gh<_i264.HadithRepository>()),
    );
    gh.lazySingleton<_i850.SebhaLocalDataSource>(
      () => _i850.SebhaLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i679.OnboardingLocalDataSource>(
      () => _i679.OnboardingLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i499.LoadSuraVersesUseCase>(
      () => _i499.LoadSuraVersesUseCase(gh<_i999.SuraDetailsRepository>()),
    );
    gh.lazySingleton<_i509.QuranLocalDataSource>(
      () => _i509.QuranLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i856.SplashLocalDataSource>(
      () => _i856.SplashLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i561.OnboardingRepository>(
      () =>
          _i348.OnboardingRepositoryImpl(gh<_i679.OnboardingLocalDataSource>()),
    );
    gh.lazySingleton<_i336.PrayerNotificationDataSource>(
      () => _i336.PrayerNotificationDataSourceImpl(
        gh<_i163.FlutterLocalNotificationsPlugin>(),
      ),
    );
    gh.factory<_i164.SuraDetailsCubit>(
      () => _i164.SuraDetailsCubit(gh<_i499.LoadSuraVersesUseCase>()),
    );
    gh.lazySingleton<_i962.CompleteOnboardingUseCase>(
      () => _i962.CompleteOnboardingUseCase(gh<_i561.OnboardingRepository>()),
    );
    gh.lazySingleton<_i299.GetOnboardingPagesUseCase>(
      () => _i299.GetOnboardingPagesUseCase(gh<_i561.OnboardingRepository>()),
    );
    gh.lazySingleton<_i84.RadioRepository>(
      () => _i7.RadioRepositoryImpl(gh<_i643.RadioRemoteDataSource>()),
    );
    gh.lazySingleton<_i430.MainLayoutRepository>(
      () =>
          _i241.MainLayoutRepositoryImpl(gh<_i869.MainLayoutLocalDataSource>()),
    );
    gh.lazySingleton<_i723.QuranRepository>(
      () => _i5.QuranRepositoryImpl(gh<_i509.QuranLocalDataSource>()),
    );
    gh.lazySingleton<_i550.TimeRepository>(
      () => _i417.TimeRepositoryImpl(
        gh<_i1017.TimeRemoteDataSource>(),
        gh<_i220.TimeLocalDataSource>(),
        gh<_i336.PrayerNotificationDataSource>(),
      ),
    );
    gh.lazySingleton<_i737.GetAzkarCategoriesUseCase>(
      () => _i737.GetAzkarCategoriesUseCase(gh<_i550.TimeRepository>()),
    );
    gh.lazySingleton<_i465.GetNotificationsMutedUseCase>(
      () => _i465.GetNotificationsMutedUseCase(gh<_i550.TimeRepository>()),
    );
    gh.lazySingleton<_i772.GetPrayerTimesUseCase>(
      () => _i772.GetPrayerTimesUseCase(gh<_i550.TimeRepository>()),
    );
    gh.lazySingleton<_i724.LoadAzkarUseCase>(
      () => _i724.LoadAzkarUseCase(gh<_i550.TimeRepository>()),
    );
    gh.lazySingleton<_i403.SchedulePrayerNotificationsUseCase>(
      () =>
          _i403.SchedulePrayerNotificationsUseCase(gh<_i550.TimeRepository>()),
    );
    gh.lazySingleton<_i851.ToggleNotificationsMutedUseCase>(
      () => _i851.ToggleNotificationsMutedUseCase(gh<_i550.TimeRepository>()),
    );
    gh.factory<_i238.HadithCubit>(
      () => _i238.HadithCubit(gh<_i277.LoadHadithUseCase>()),
    );
    gh.factory<_i482.OnboardingCubit>(
      () => _i482.OnboardingCubit(
        gh<_i299.GetOnboardingPagesUseCase>(),
        gh<_i962.CompleteOnboardingUseCase>(),
      ),
    );
    gh.lazySingleton<_i210.GetMostRecentSurasUseCase>(
      () => _i210.GetMostRecentSurasUseCase(gh<_i723.QuranRepository>()),
    );
    gh.lazySingleton<_i292.GetSurasUseCase>(
      () => _i292.GetSurasUseCase(gh<_i723.QuranRepository>()),
    );
    gh.lazySingleton<_i211.SaveMostRecentSuraUseCase>(
      () => _i211.SaveMostRecentSuraUseCase(gh<_i723.QuranRepository>()),
    );
    gh.lazySingleton<_i193.SplashRepository>(
      () => _i424.SplashRepositoryImpl(gh<_i856.SplashLocalDataSource>()),
    );
    gh.factory<_i599.TimeCubit>(
      () => _i599.TimeCubit(
        gh<_i772.GetPrayerTimesUseCase>(),
        gh<_i737.GetAzkarCategoriesUseCase>(),
        gh<_i465.GetNotificationsMutedUseCase>(),
        gh<_i851.ToggleNotificationsMutedUseCase>(),
        gh<_i403.SchedulePrayerNotificationsUseCase>(),
      ),
    );
    gh.lazySingleton<_i749.SebhaRepository>(
      () => _i208.SebhaRepositoryImpl(gh<_i850.SebhaLocalDataSource>()),
    );
    gh.lazySingleton<_i706.CheckOnboardingStatusUseCase>(
      () => _i706.CheckOnboardingStatusUseCase(gh<_i193.SplashRepository>()),
    );
    gh.lazySingleton<_i512.GetNavTabsUseCase>(
      () => _i512.GetNavTabsUseCase(gh<_i430.MainLayoutRepository>()),
    );
    gh.factory<_i558.SplashCubit>(
      () => _i558.SplashCubit(gh<_i706.CheckOnboardingStatusUseCase>()),
    );
    gh.lazySingleton<_i605.GetRadioChannelsUseCase>(
      () => _i605.GetRadioChannelsUseCase(gh<_i84.RadioRepository>()),
    );
    gh.lazySingleton<_i763.GetRecitersForSuraUseCase>(
      () => _i763.GetRecitersForSuraUseCase(gh<_i84.RadioRepository>()),
    );
    gh.factory<_i476.MainLayoutCubit>(
      () => _i476.MainLayoutCubit(gh<_i512.GetNavTabsUseCase>()),
    );
    gh.lazySingleton<_i477.AddPraiseUseCase>(
      () => _i477.AddPraiseUseCase(gh<_i749.SebhaRepository>()),
    );
    gh.lazySingleton<_i625.DeletePraiseUseCase>(
      () => _i625.DeletePraiseUseCase(gh<_i749.SebhaRepository>()),
    );
    gh.lazySingleton<_i567.GetPraisesUseCase>(
      () => _i567.GetPraisesUseCase(gh<_i749.SebhaRepository>()),
    );
    gh.factory<_i725.RadioCubit>(
      () => _i725.RadioCubit(
        gh<_i605.GetRadioChannelsUseCase>(),
        gh<_i763.GetRecitersForSuraUseCase>(),
        gh<_i292.GetSurasUseCase>(),
      ),
    );
    gh.factory<_i1044.QuranCubit>(
      () => _i1044.QuranCubit(
        gh<_i292.GetSurasUseCase>(),
        gh<_i210.GetMostRecentSurasUseCase>(),
        gh<_i211.SaveMostRecentSuraUseCase>(),
      ),
    );
    gh.factory<_i422.AzkarCubit>(
      () => _i422.AzkarCubit(gh<_i724.LoadAzkarUseCase>()),
    );
    gh.factory<_i754.SebhaCubit>(
      () => _i754.SebhaCubit(
        gh<_i567.GetPraisesUseCase>(),
        gh<_i477.AddPraiseUseCase>(),
        gh<_i625.DeletePraiseUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
