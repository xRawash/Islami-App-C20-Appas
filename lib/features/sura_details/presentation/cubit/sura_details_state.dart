import 'package:equatable/equatable.dart';

sealed class SuraDetailsState extends Equatable {
  const SuraDetailsState();

  @override
  List<Object?> get props => [];
}

final class SuraDetailsLoading extends SuraDetailsState {
  const SuraDetailsLoading();
}

final class SuraDetailsLoaded extends SuraDetailsState {
  final List<String> verses;

  const SuraDetailsLoaded(this.verses);

  @override
  List<Object?> get props => [verses];
}

final class SuraDetailsError extends SuraDetailsState {
  final String message;

  const SuraDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
