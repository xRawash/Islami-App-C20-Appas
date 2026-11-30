import 'package:quran_app_abbas/core/usecases/usecase.dart';

abstract interface class SplashRepository {
  Future<Result<bool>> checkOnboardingStatus();
}
