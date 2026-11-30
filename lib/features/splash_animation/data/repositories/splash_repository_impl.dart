import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/splash_animation/data/datasources/splash_local_datasource.dart';
import 'package:quran_app_abbas/features/splash_animation/domain/repositories/splash_repository.dart';

@LazySingleton(as: SplashRepository)
class SplashRepositoryImpl implements SplashRepository {
  final SplashLocalDataSource _localDataSource;

  const SplashRepositoryImpl(this._localDataSource);

  @override
  Future<Result<bool>> checkOnboardingStatus() async {
    try {
      final status = await _localDataSource.getOnboardingStatus();
      return Success(status);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
