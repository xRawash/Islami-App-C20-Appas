import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/splash_animation/domain/repositories/splash_repository.dart';

@lazySingleton
class CheckOnboardingStatusUseCase implements UseCase<bool, NoParams> {
  final SplashRepository _repository;

  const CheckOnboardingStatusUseCase(this._repository);

  @override
  Future<Result<bool>> call(NoParams params) {
    return _repository.checkOnboardingStatus();
  }
}
