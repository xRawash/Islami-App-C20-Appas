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
import '../../features/main_layout/presentation/pages/tabs/hadith/data/datasources/hadith_local_datasource.dart'
    as _i104;
import '../../features/main_layout/presentation/pages/tabs/hadith/data/repositories/hadith_repository_impl.dart'
    as _i710;
import '../../features/main_layout/presentation/pages/tabs/hadith/domain/repositories/hadith_repository.dart'
    as _i844;
import '../../features/main_layout/presentation/pages/tabs/hadith/domain/usecases/load_hadith_usecase.dart'
    as _i742;
import '../../features/main_layout/presentation/pages/tabs/hadith/presentation/cubit/hadith_cubit.dart'
    as _i1029;
import '../../features/main_layout/presentation/pages/tabs/quran/data/datasources/quran_local_datasource.dart'
    as _i829;
import '../../features/main_layout/presentation/pages/tabs/quran/data/repositories/quran_repository_impl.dart'
    as _i396;
import '../../features/main_layout/presentation/pages/tabs/quran/domain/repositories/quran_repository.dart'
    as _i578;
import '../../features/main_layout/presentation/pages/tabs/quran/domain/usecases/get_most_recent_suras_usecase.dart'
    as _i3;
import '../../features/main_layout/presentation/pages/tabs/quran/domain/usecases/get_suras_usecase.dart'
    as _i338;
import '../../features/main_layout/presentation/pages/tabs/quran/domain/usecases/save_most_recent_sura_usecase.dart'
    as _i101;
import '../../features/main_layout/presentation/pages/tabs/quran/presentation/cubit/quran_cubit.dart'
    as _i483;
import '../../features/main_layout/presentation/pages/tabs/radio/data/datasources/islami_audio_handler.dart'
    as _i985;
import '../../features/main_layout/presentation/pages/tabs/radio/data/datasources/radio_remote_datasource.dart'
    as _i978;
import '../../features/main_layout/presentation/pages/tabs/radio/data/repositories/radio_repository_impl.dart'
    as _i548;
import '../../features/main_layout/presentation/pages/tabs/radio/domain/repositories/radio_repository.dart'
    as _i144;
import '../../features/main_layout/presentation/pages/tabs/radio/domain/usecases/get_radio_channels_usecase.dart'
    as _i148;
import '../../features/main_layout/presentation/pages/tabs/radio/domain/usecases/get_reciters_for_sura_usecase.dart'
    as _i554;
import '../../features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_cubit.dart'
    as _i436;
import '../../features/main_layout/presentation/pages/tabs/radio/presentation/cubit/radio_cubit.dart'
    as _i831;
import '../../features/main_layout/presentation/pages/tabs/sebha/data/datasources/sebha_local_datasource.dart'
    as _i429;
import '../../features/main_layout/presentation/pages/tabs/sebha/data/repositories/sebha_repository_impl.dart'
    as _i397;
import '../../features/main_layout/presentation/pages/tabs/sebha/domain/repositories/sebha_repository.dart'
    as _i76;
import '../../features/main_layout/presentation/pages/tabs/sebha/domain/usecases/add_praise_usecase.dart'
    as _i1002;
import '../../features/main_layout/presentation/pages/tabs/sebha/domain/usecases/delete_praise_usecase.dart'
    as _i478;
import '../../features/main_layout/presentation/pages/tabs/sebha/domain/usecases/get_praises_usecase.dart'
    as _i98;
import '../../features/main_layout/presentation/pages/tabs/sebha/presentation/cubit/sebha_cubit.dart'
    as _i683;
import '../../features/main_layout/presentation/pages/tabs/time/data/datasources/prayer_notification_datasource.dart'
    as _i926;
import '../../features/main_layout/presentation/pages/tabs/time/data/datasources/time_local_datasource.dart'
    as _i663;
import '../../features/main_layout/presentation/pages/tabs/time/data/datasources/time_remote_datasource.dart'
    as _i1056;
import '../../features/main_layout/presentation/pages/tabs/time/data/repositories/time_repository_impl.dart'
    as _i442;
import '../../features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart'
    as _i874;
import '../../features/main_layout/presentation/pages/tabs/time/domain/usecases/get_azkar_categories_usecase.dart'
    as _i508;
import '../../features/main_layout/presentation/pages/tabs/time/domain/usecases/get_notifications_muted_usecase.dart'
    as _i300;
import '../../features/main_layout/presentation/pages/tabs/time/domain/usecases/get_prayer_times_usecase.dart'
    as _i894;
import '../../features/main_layout/presentation/pages/tabs/time/domain/usecases/load_azkar_usecase.dart'
    as _i927;
import '../../features/main_layout/presentation/pages/tabs/time/domain/usecases/schedule_prayer_notifications_usecase.dart'
    as _i264;
import '../../features/main_layout/presentation/pages/tabs/time/domain/usecases/toggle_notifications_muted_usecase.dart'
    as _i812;
import '../../features/main_layout/presentation/pages/tabs/time/presentation/cubit/azkar_cubit.dart'
    as _i604;
import '../../features/main_layout/presentation/pages/tabs/time/presentation/cubit/time_cubit.dart'
    as _i789;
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
    await gh.factoryAsync<_i985.IslamiAudioHandler>(
      () => registerModule.audioHandler,
      preResolve: true,
    );
    gh.lazySingleton<_i519.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i163.FlutterLocalNotificationsPlugin>(
      () => registerModule.localNotificationsPlugin,
    );
    gh.lazySingleton<_i675.SuraDetailsLocalDataSource>(
      () => const _i675.SuraDetailsLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i104.HadithLocalDataSource>(
      () => const _i104.HadithLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i869.MainLayoutLocalDataSource>(
      () => const _i869.MainLayoutLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i436.AudioPlayerCubit>(
      () => _i436.AudioPlayerCubit(gh<_i985.IslamiAudioHandler>()),
    );
    gh.lazySingleton<_i978.RadioRemoteDataSource>(
      () => _i978.RadioRemoteDataSourceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i663.TimeLocalDataSource>(
      () => _i663.TimeLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i999.SuraDetailsRepository>(
      () => _i947.SuraDetailsRepositoryImpl(
        gh<_i675.SuraDetailsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i679.OnboardingLocalDataSource>(
      () => _i679.OnboardingLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i499.LoadSuraVersesUseCase>(
      () => _i499.LoadSuraVersesUseCase(gh<_i999.SuraDetailsRepository>()),
    );
    gh.lazySingleton<_i844.HadithRepository>(
      () => _i710.HadithRepositoryImpl(gh<_i104.HadithLocalDataSource>()),
    );
    gh.lazySingleton<_i1056.TimeRemoteDataSource>(
      () => _i1056.TimeRemoteDataSourceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i926.PrayerNotificationDataSource>(
      () => _i926.PrayerNotificationDataSourceImpl(
        gh<_i163.FlutterLocalNotificationsPlugin>(),
      ),
    );
    gh.lazySingleton<_i829.QuranLocalDataSource>(
      () => _i829.QuranLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i429.SebhaLocalDataSource>(
      () => _i429.SebhaLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i856.SplashLocalDataSource>(
      () => _i856.SplashLocalDataSourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i561.OnboardingRepository>(
      () =>
          _i348.OnboardingRepositoryImpl(gh<_i679.OnboardingLocalDataSource>()),
    );
    gh.lazySingleton<_i578.QuranRepository>(
      () => _i396.QuranRepositoryImpl(gh<_i829.QuranLocalDataSource>()),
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
    gh.lazySingleton<_i430.MainLayoutRepository>(
      () =>
          _i241.MainLayoutRepositoryImpl(gh<_i869.MainLayoutLocalDataSource>()),
    );
    gh.lazySingleton<_i742.LoadHadithUseCase>(
      () => _i742.LoadHadithUseCase(gh<_i844.HadithRepository>()),
    );
    gh.lazySingleton<_i144.RadioRepository>(
      () => _i548.RadioRepositoryImpl(gh<_i978.RadioRemoteDataSource>()),
    );
    gh.lazySingleton<_i76.SebhaRepository>(
      () => _i397.SebhaRepositoryImpl(gh<_i429.SebhaLocalDataSource>()),
    );
    gh.factory<_i482.OnboardingCubit>(
      () => _i482.OnboardingCubit(
        gh<_i299.GetOnboardingPagesUseCase>(),
        gh<_i962.CompleteOnboardingUseCase>(),
      ),
    );
    gh.lazySingleton<_i193.SplashRepository>(
      () => _i424.SplashRepositoryImpl(gh<_i856.SplashLocalDataSource>()),
    );
    gh.factory<_i1029.HadithCubit>(
      () => _i1029.HadithCubit(gh<_i742.LoadHadithUseCase>()),
    );
    gh.lazySingleton<_i706.CheckOnboardingStatusUseCase>(
      () => _i706.CheckOnboardingStatusUseCase(gh<_i193.SplashRepository>()),
    );
    gh.lazySingleton<_i512.GetNavTabsUseCase>(
      () => _i512.GetNavTabsUseCase(gh<_i430.MainLayoutRepository>()),
    );
    gh.lazySingleton<_i874.TimeRepository>(
      () => _i442.TimeRepositoryImpl(
        gh<_i1056.TimeRemoteDataSource>(),
        gh<_i663.TimeLocalDataSource>(),
        gh<_i926.PrayerNotificationDataSource>(),
      ),
    );
    gh.factory<_i558.SplashCubit>(
      () => _i558.SplashCubit(gh<_i706.CheckOnboardingStatusUseCase>()),
    );
    gh.lazySingleton<_i508.GetAzkarCategoriesUseCase>(
      () => _i508.GetAzkarCategoriesUseCase(gh<_i874.TimeRepository>()),
    );
    gh.lazySingleton<_i300.GetNotificationsMutedUseCase>(
      () => _i300.GetNotificationsMutedUseCase(gh<_i874.TimeRepository>()),
    );
    gh.lazySingleton<_i894.GetPrayerTimesUseCase>(
      () => _i894.GetPrayerTimesUseCase(gh<_i874.TimeRepository>()),
    );
    gh.lazySingleton<_i927.LoadAzkarUseCase>(
      () => _i927.LoadAzkarUseCase(gh<_i874.TimeRepository>()),
    );
    gh.lazySingleton<_i264.SchedulePrayerNotificationsUseCase>(
      () =>
          _i264.SchedulePrayerNotificationsUseCase(gh<_i874.TimeRepository>()),
    );
    gh.lazySingleton<_i812.ToggleNotificationsMutedUseCase>(
      () => _i812.ToggleNotificationsMutedUseCase(gh<_i874.TimeRepository>()),
    );
    gh.lazySingleton<_i1002.AddPraiseUseCase>(
      () => _i1002.AddPraiseUseCase(gh<_i76.SebhaRepository>()),
    );
    gh.lazySingleton<_i478.DeletePraiseUseCase>(
      () => _i478.DeletePraiseUseCase(gh<_i76.SebhaRepository>()),
    );
    gh.lazySingleton<_i98.GetPraisesUseCase>(
      () => _i98.GetPraisesUseCase(gh<_i76.SebhaRepository>()),
    );
    gh.factory<_i476.MainLayoutCubit>(
      () => _i476.MainLayoutCubit(gh<_i512.GetNavTabsUseCase>()),
    );
    gh.lazySingleton<_i3.GetMostRecentSurasUseCase>(
      () => _i3.GetMostRecentSurasUseCase(gh<_i578.QuranRepository>()),
    );
    gh.lazySingleton<_i338.GetSurasUseCase>(
      () => _i338.GetSurasUseCase(gh<_i578.QuranRepository>()),
    );
    gh.lazySingleton<_i101.SaveMostRecentSuraUseCase>(
      () => _i101.SaveMostRecentSuraUseCase(gh<_i578.QuranRepository>()),
    );
    gh.lazySingleton<_i148.GetRadioChannelsUseCase>(
      () => _i148.GetRadioChannelsUseCase(gh<_i144.RadioRepository>()),
    );
    gh.lazySingleton<_i554.GetRecitersForSuraUseCase>(
      () => _i554.GetRecitersForSuraUseCase(gh<_i144.RadioRepository>()),
    );
    gh.factory<_i683.SebhaCubit>(
      () => _i683.SebhaCubit(
        gh<_i98.GetPraisesUseCase>(),
        gh<_i1002.AddPraiseUseCase>(),
        gh<_i478.DeletePraiseUseCase>(),
      ),
    );
    gh.factory<_i604.AzkarCubit>(
      () => _i604.AzkarCubit(gh<_i927.LoadAzkarUseCase>()),
    );
    gh.factory<_i789.TimeCubit>(
      () => _i789.TimeCubit(
        gh<_i894.GetPrayerTimesUseCase>(),
        gh<_i508.GetAzkarCategoriesUseCase>(),
        gh<_i300.GetNotificationsMutedUseCase>(),
        gh<_i812.ToggleNotificationsMutedUseCase>(),
        gh<_i264.SchedulePrayerNotificationsUseCase>(),
      ),
    );
    gh.factory<_i483.QuranCubit>(
      () => _i483.QuranCubit(
        gh<_i338.GetSurasUseCase>(),
        gh<_i3.GetMostRecentSurasUseCase>(),
        gh<_i101.SaveMostRecentSuraUseCase>(),
      ),
    );
    gh.factory<_i831.RadioCubit>(
      () => _i831.RadioCubit(
        gh<_i148.GetRadioChannelsUseCase>(),
        gh<_i554.GetRecitersForSuraUseCase>(),
        gh<_i338.GetSurasUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
