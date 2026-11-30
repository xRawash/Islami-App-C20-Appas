import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/splash_animation/domain/usecases/check_onboarding_status_usecase.dart';
import 'package:quran_app_abbas/features/splash_animation/presentation/cubit/splash_state.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  final CheckOnboardingStatusUseCase _checkOnboardingStatusUseCase;

  SplashCubit(this._checkOnboardingStatusUseCase) : super(const SplashInitial());

  Future<void> completeSplash() async {
    final result = await _checkOnboardingStatusUseCase(const NoParams());
    final isFinished = result.fold(
      onFailure: (_) => false,
      onSuccess: (value) => value,
    );
    if (!isClosed) {
      emit(SplashCompleted(isFinishedOnboarding: isFinished));
    }
  }
}
