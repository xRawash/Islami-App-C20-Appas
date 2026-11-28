import 'package:equatable/equatable.dart';

class SebhaState extends Equatable {
  final List<String> praises;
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

  SebhaState copyWith({
    List<String>? praises,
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
