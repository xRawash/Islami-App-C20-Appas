import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/sura_details/domain/usecases/load_sura_verses_usecase.dart';
import 'package:quran_app_abbas/features/sura_details/presentation/cubit/sura_details_state.dart';

@injectable
class SuraDetailsCubit extends Cubit<SuraDetailsState> {
  static const int _maxCharsPerPage = 650;

  final LoadSuraVersesUseCase _loadSuraVersesUseCase;

  SuraDetailsCubit(this._loadSuraVersesUseCase)
      : super(const SuraDetailsLoading());

  Future<void> loadSura(String suraIndex) async {
    emit(const SuraDetailsLoading());
    final result = await _loadSuraVersesUseCase(suraIndex);
    if (isClosed) return;
    result.fold(
      onFailure: (failure) => emit(SuraDetailsError(failure.message)),
      onSuccess: (verses) => emit(
        SuraDetailsLoaded(
          pages: _paginateVerses(verses),
          currentPage: 0,
        ),
      ),
    );
  }

  void onPageChanged(int pageIndex) {
    final current = state;
    if (current is SuraDetailsLoaded) {
      emit(current.copyWith(currentPage: pageIndex));
    }
  }

  List<String> _paginateVerses(List<String> verses) {
    if (verses.isEmpty) return const [''];

    final List<String> pages = [];
    final StringBuffer buffer = StringBuffer();

    for (final verse in verses) {
      if (buffer.isNotEmpty &&
          buffer.length + verse.length + 1 > _maxCharsPerPage) {
        pages.add(buffer.toString());
        buffer.clear();
      }
      if (buffer.isNotEmpty) {
        buffer.write(' ');
      }
      buffer.write(verse);
    }

    if (buffer.isNotEmpty) {
      pages.add(buffer.toString());
    }

    return pages;
  }
}
