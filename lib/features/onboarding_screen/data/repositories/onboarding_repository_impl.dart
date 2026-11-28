import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/data/datasources/onboarding_local_datasource.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/entities/onboarding_entity.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/repositories/onboarding_repository.dart';

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource _localDataSource;

  const OnboardingRepositoryImpl(this._localDataSource);

  @override
  List<OnboardingEntity> getOnboardingPages() {
    return _localDataSource.getOnboardingPages();
  }

  @override
  Future<Result<void>> completeOnboarding() async {
    try {
      await _localDataSource.saveOnboardingCompleted();
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
