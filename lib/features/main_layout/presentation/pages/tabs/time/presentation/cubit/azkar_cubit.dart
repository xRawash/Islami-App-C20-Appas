import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/usecases/load_azkar_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/cubit/azkar_state.dart';

@injectable
class AzkarCubit extends Cubit<AzkarState> {
  final LoadAzkarUseCase _loadAzkarUseCase;

  AzkarCubit(this._loadAzkarUseCase) : super(const AzkarLoading());

  Future<void> loadAzkar(String azkarId) async {
    emit(const AzkarLoading());
    final result = await _loadAzkarUseCase(azkarId);
    if (isClosed) return;
    result.fold(
      onFailure: (failure) => emit(AzkarError(failure.message)),
      onSuccess: (items) => emit(
        AzkarLoaded(
          items: items,
          remainingCounts: items.map((e) => e.initialCount).toList(),
        ),
      ),
    );
  }

  void decrementCount(int index) {
    final currentState = state;
    if (currentState is! AzkarLoaded) return;
    if (index < 0 || index >= currentState.remainingCounts.length) return;
    if (currentState.remainingCounts[index] <= 0) return;

    final updatedCounts = List<int>.from(currentState.remainingCounts);
    updatedCounts[index] = updatedCounts[index] - 1;
    emit(
      AzkarLoaded(
        items: currentState.items,
        remainingCounts: updatedCounts,
      ),
    );
  }
}
