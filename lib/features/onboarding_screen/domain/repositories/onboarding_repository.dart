import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/entities/onboarding_entity.dart';

abstract interface class OnboardingRepository {
  List<OnboardingEntity> getOnboardingPages();
  Future<Result<void>> completeOnboarding();
}
