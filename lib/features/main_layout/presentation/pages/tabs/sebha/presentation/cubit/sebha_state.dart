import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/entities/praise_entity.dart';

class SebhaState extends Equatable {
  final List<PraiseEntity> praises;
  final List<int> counts;
  final int currentPageIndex;
  final double turns;
  final bool shouldAnimatePage;

  const SebhaState({
    required this.praises,
    required this.counts,
    this.currentPageIndex = 0,
    this.turns = 0,
    this.shouldAnimatePage = false,
  });

  bool get canDeleteCurrent =>
      praises.isNotEmpty &&
      currentPageIndex >= 0 &&
      currentPageIndex < praises.length &&
      praises[currentPageIndex].isCustom;

  int get currentCount =>
      (currentPageIndex >= 0 && currentPageIndex < counts.length)
          ? counts[currentPageIndex]
          : 0;

  SebhaState copyWith({
    List<PraiseEntity>? praises,
    List<int>? counts,
    int? currentPageIndex,
    double? turns,
    bool? shouldAnimatePage,
  }) {
    return SebhaState(
      praises: praises ?? this.praises,
      counts: counts ?? this.counts,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      turns: turns ?? this.turns,
      shouldAnimatePage: shouldAnimatePage ?? false,
    );
  }

  @override
  List<Object?> get props => [
        praises,
        counts,
        currentPageIndex,
        turns,
        shouldAnimatePage,
      ];
}
