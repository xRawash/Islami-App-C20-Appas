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
  final List<String> pages;
  final int currentPage;

  const SuraDetailsLoaded({
    required this.pages,
    this.currentPage = 0,
  });

  SuraDetailsLoaded copyWith({
    List<String>? pages,
    int? currentPage,
  }) {
    return SuraDetailsLoaded(
      pages: pages ?? this.pages,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [pages, currentPage];
}

final class SuraDetailsError extends SuraDetailsState {
  final String message;

  const SuraDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
