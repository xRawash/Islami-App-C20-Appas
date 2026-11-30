import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/usecases/complete_onboarding_usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/usecases/get_onboarding_pages_usecase.dart';
import 'package:quran_app_abbas/features/onboarding_screen/presentation/cubit/onboarding_state.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  final GetOnboardingPagesUseCase _getOnboardingPagesUseCase;
  final CompleteOnboardingUseCase _completeOnboardingUseCase;

  OnboardingCubit(
    this._getOnboardingPagesUseCase,
    this._completeOnboardingUseCase,
  ) : super(const OnboardingState(pages: [])) {
    _loadPages();
  }

  void _loadPages() {
    final pages = _getOnboardingPagesUseCase(const NoParams());
    emit(state.copyWith(pages: pages));
  }

  void onPageChanged(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> finishOnboarding() async {
    await _completeOnboardingUseCase(const NoParams());
    if (!isClosed) {
      emit(state.copyWith(isCompleted: true));
    }
  }
}
