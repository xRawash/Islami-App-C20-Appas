import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/usecases/add_praise_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/usecases/delete_praise_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/usecases/get_praises_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/presentation/cubit/sebha_state.dart';

@injectable
class SebhaCubit extends Cubit<SebhaState> {
  static const int _beadsPerRotation = 30;

  final GetPraisesUseCase _getPraisesUseCase;
  final AddPraiseUseCase _addPraiseUseCase;
  final DeletePraiseUseCase _deletePraiseUseCase;

  SebhaCubit(
    this._getPraisesUseCase,
    this._addPraiseUseCase,
    this._deletePraiseUseCase,
  ) : super(const SebhaState(praises: [], counts: [])) {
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

    final double nextTurns = state.turns + (1 / _beadsPerRotation);
    final List<int> nextCounts = List<int>.from(state.counts);
    nextCounts[state.currentPageIndex]++;

    emit(
      state.copyWith(
        turns: nextTurns,
        counts: nextCounts,
      ),
    );
  }

  void resetCurrentCount() {
    if (state.praises.isEmpty || state.currentCount == 0) return;

    final List<int> nextCounts = List<int>.from(state.counts);
    nextCounts[state.currentPageIndex] = 0;

    emit(
      state.copyWith(
        counts: nextCounts,
        turns: 0,
        shouldAnimatePage: false,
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

  Future<void> addPraise(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final previousLength = state.praises.length;
    final result = await _addPraiseUseCase(trimmed);
    if (isClosed) return;

    result.fold(
      onFailure: (_) {},
      onSuccess: (updatedPraises) {
        final nextCounts = List<int>.from(state.counts);
        while (nextCounts.length < updatedPraises.length) {
          nextCounts.add(0);
        }
        final addedNew = updatedPraises.length > previousLength;
        final targetIndex = addedNew
            ? updatedPraises.length - 1
            : updatedPraises
                .indexWhere((p) => p.text == trimmed)
                .clamp(0, updatedPraises.length - 1);

        emit(
          state.copyWith(
            praises: updatedPraises,
            counts: nextCounts,
            currentPageIndex: targetIndex,
            turns: 0,
            shouldAnimatePage: true,
          ),
        );
      },
    );
  }

  Future<void> deleteCurrentPraise() async {
    if (!state.canDeleteCurrent) return;

    final deletedIndex = state.currentPageIndex;
    final praiseText = state.praises[deletedIndex].text;
    final result = await _deletePraiseUseCase(praiseText);
    if (isClosed) return;

    result.fold(
      onFailure: (_) {},
      onSuccess: (updatedPraises) {
        final nextCounts = List<int>.from(state.counts);
        if (deletedIndex < nextCounts.length) {
          nextCounts.removeAt(deletedIndex);
        }
        final nextIndex = deletedIndex >= updatedPraises.length
            ? updatedPraises.length - 1
            : deletedIndex;

        emit(
          state.copyWith(
            praises: updatedPraises,
            counts: nextCounts,
            currentPageIndex: nextIndex.clamp(0, updatedPraises.length - 1),
            turns: 0,
            shouldAnimatePage: true,
          ),
        );
      },
    );
  }
}
