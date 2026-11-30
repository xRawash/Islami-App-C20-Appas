import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/usecases/load_hadith_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/presentation/cubit/hadith_state.dart';

@injectable
class HadithCubit extends Cubit<HadithState> {
  final LoadHadithUseCase _loadHadithUseCase;

  HadithCubit(this._loadHadithUseCase) : super(const HadithLoading());

  Future<void> loadHadith(int index) async {
    emit(const HadithLoading());
    final result = await _loadHadithUseCase(index);
    if (isClosed) return;
    result.fold(
      onFailure: (failure) => emit(HadithError(failure.message)),
      onSuccess: (hadith) => emit(HadithLoaded(hadith)),
    );
  }
}
