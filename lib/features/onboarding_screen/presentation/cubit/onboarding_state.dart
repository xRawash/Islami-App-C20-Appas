import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/entities/onboarding_entity.dart';

class OnboardingState extends Equatable {
  final List<OnboardingEntity> pages;
  final int currentIndex;
  final bool isCompleted;

  const OnboardingState({
    required this.pages,
    this.currentIndex = 0,
    this.isCompleted = false,
  });

  OnboardingState copyWith({
    List<OnboardingEntity>? pages,
    int? currentIndex,
    bool? isCompleted,
  }) {
    return OnboardingState(
      pages: pages ?? this.pages,
      currentIndex: currentIndex ?? this.currentIndex,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [pages, currentIndex, isCompleted];
}
