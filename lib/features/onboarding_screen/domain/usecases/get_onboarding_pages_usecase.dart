import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/entities/onboarding_entity.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/repositories/onboarding_repository.dart';

@lazySingleton
class GetOnboardingPagesUseCase
    implements SyncUseCase<List<OnboardingEntity>, NoParams> {
  final OnboardingRepository _repository;

  const GetOnboardingPagesUseCase(this._repository);

  @override
  List<OnboardingEntity> call(NoParams params) {
    return _repository.getOnboardingPages();
  }
}
