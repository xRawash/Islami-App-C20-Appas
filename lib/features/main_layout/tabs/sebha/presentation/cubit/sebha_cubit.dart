import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/domain/usecases/get_praises_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/presentation/cubit/sebha_state.dart';

@injectable
class SebhaCubit extends Cubit<SebhaState> {
  static const int _maxCount = 33;

  final GetPraisesUseCase _getPraisesUseCase;

  SebhaCubit(this._getPraisesUseCase)
      : super(const SebhaState(praises: [], counts: [])) {
    _init();
  }

  void _init() {
    final praises = _getPraisesUseCase(const NoParams());
    emit(
      SebhaState(
        praises: praises,
        counts: List.filled(praises.length, 0),
      ),
    );
  }

  void tapSebha() {
    if (state.praises.isEmpty) return;

    final double nextTurns = state.turns + (1 / _maxCount);
    final List<int> nextCounts = List<int>.from(state.counts);
    nextCounts[state.currentPageIndex]++;

    int nextPageIndex = state.currentPageIndex;
    bool shouldAnimate = false;

    if (nextCounts[state.currentPageIndex] >= _maxCount) {
      nextCounts[state.currentPageIndex] = 0;
      nextPageIndex = (state.currentPageIndex + 1) % state.praises.length;
      shouldAnimate = true;
    }

    emit(
      state.copyWith(
        turns: nextTurns,
        counts: nextCounts,
        currentPageIndex: nextPageIndex,
        shouldAnimatePage: shouldAnimate,
      ),
    );
  }

  void onPageChanged(int newIndex) {
    emit(
      state.copyWith(
        currentPageIndex: newIndex,
        turns: 0,
        shouldAnimatePage: false,
      ),
    );
  }
}
