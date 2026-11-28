import 'package:equatable/equatable.dart';

sealed class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object?> get props => [];
}

final class SplashInitial extends SplashState {
  const SplashInitial();
}

final class SplashCompleted extends SplashState {
  final bool isFinishedOnboarding;

  const SplashCompleted({required this.isFinishedOnboarding});

  @override
  List<Object?> get props => [isFinishedOnboarding];
}
