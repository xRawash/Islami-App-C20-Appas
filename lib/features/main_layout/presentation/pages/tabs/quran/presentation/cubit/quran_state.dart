import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';

class QuranState extends Equatable {
  final List<SuraEntity> displayedSuras;
  final List<SuraEntity> mostRecentSuras;
  final int currentPage;
  final bool isLoadingMore;
  final bool hasMore;
  final String searchQuery;

  const QuranState({
    this.displayedSuras = const [],
    this.mostRecentSuras = const [],
    this.currentPage = 1,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.searchQuery = '',
  });

  QuranState copyWith({
    List<SuraEntity>? displayedSuras,
    List<SuraEntity>? mostRecentSuras,
    int? currentPage,
    bool? isLoadingMore,
    bool? hasMore,
    String? searchQuery,
  }) {
    return QuranState(
      displayedSuras: displayedSuras ?? this.displayedSuras,
      mostRecentSuras: mostRecentSuras ?? this.mostRecentSuras,
      currentPage: currentPage ?? this.currentPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        displayedSuras,
        mostRecentSuras,
        currentPage,
        isLoadingMore,
        hasMore,
        searchQuery,
      ];
}
