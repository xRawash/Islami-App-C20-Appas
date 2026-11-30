import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/repositories/onboarding_repository.dart';

@lazySingleton
class CompleteOnboardingUseCase implements UseCase<void, NoParams> {
  final OnboardingRepository _repository;

  const CompleteOnboardingUseCase(this._repository);

  @override
  Future<Result<void>> call(NoParams params) {
    return _repository.completeOnboarding();
  }
}
