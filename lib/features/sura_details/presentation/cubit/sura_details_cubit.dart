import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/sura_details/domain/usecases/load_sura_verses_usecase.dart';
import 'package:quran_app_abbas/features/sura_details/presentation/cubit/sura_details_state.dart';

@injectable
class SuraDetailsCubit extends Cubit<SuraDetailsState> {
  final LoadSuraVersesUseCase _loadSuraVersesUseCase;

  SuraDetailsCubit(this._loadSuraVersesUseCase)
      : super(const SuraDetailsLoading());

  Future<void> loadSura(String suraIndex) async {
    emit(const SuraDetailsLoading());
    final result = await _loadSuraVersesUseCase(suraIndex);
    if (isClosed) return;
    result.fold(
      onFailure: (failure) => emit(SuraDetailsError(failure.message)),
      onSuccess: (verses) => emit(SuraDetailsLoaded(verses)),
    );
  }
}
