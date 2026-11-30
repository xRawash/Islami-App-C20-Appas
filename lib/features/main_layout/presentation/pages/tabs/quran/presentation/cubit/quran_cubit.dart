import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/usecases/get_most_recent_suras_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/usecases/get_suras_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/usecases/save_most_recent_sura_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/cubit/quran_state.dart';

@injectable
class QuranCubit extends Cubit<QuranState> {
  static const int _pageSize = 15;

  final GetSurasUseCase _getSurasUseCase;
  final GetMostRecentSurasUseCase _getMostRecentSurasUseCase;
  final SaveMostRecentSuraUseCase _saveMostRecentSuraUseCase;

  List<SuraEntity> _allSuras = [];
  List<SuraEntity> _filteredSource = [];

  QuranCubit(
    this._getSurasUseCase,
    this._getMostRecentSurasUseCase,
    this._saveMostRecentSuraUseCase,
  ) : super(const QuranState());

  Future<void> init() async {
    _allSuras = _getSurasUseCase(const NoParams());
    _filteredSource = _allSuras;
    _emitPagedSuras(page: 1, searchQuery: '');
    await refreshMostRecent();
  }

  Future<void> refreshMostRecent() async {
    final result = await _getMostRecentSurasUseCase(const NoParams());
    result.fold(
      onFailure: (_) {},
      onSuccess: (recent) {
        if (!isClosed) {
          emit(state.copyWith(mostRecentSuras: recent));
        }
      },
    );
  }

  Future<void> saveSuraAsRecent(String suraIndex) async {
    await _saveMostRecentSuraUseCase(suraIndex);
    await refreshMostRecent();
  }

  void filterSuras(String query) {
    if (query.isEmpty) {
      _filteredSource = _allSuras;
    } else {
      final lower = query.toLowerCase();
      _filteredSource = _allSuras
          .where(
            (sura) =>
                sura.suraNameEn.toLowerCase().contains(lower) ||
                sura.suraNameAr.contains(query),
          )
          .toList();
    }
    _emitPagedSuras(page: 1, searchQuery: query);
  }

  Future<void> loadMoreSuras() async {
    if (state.isLoadingMore || !state.hasMore) return;
    emit(state.copyWith(isLoadingMore: true));

    await Future.delayed(const Duration(milliseconds: 150));
    if (isClosed) return;

    final nextPage = state.currentPage + 1;
    _emitPagedSuras(page: nextPage, isLoadingMore: false);
  }

  void _emitPagedSuras({
    required int page,
    String? searchQuery,
    bool? isLoadingMore,
  }) {
    final limit = (page * _pageSize).clamp(0, _filteredSource.length);
    final displayed = _filteredSource.sublist(0, limit);
    emit(
      state.copyWith(
        displayedSuras: displayed,
        currentPage: page,
        hasMore: displayed.length < _filteredSource.length,
        searchQuery: searchQuery ?? state.searchQuery,
        isLoadingMore: isLoadingMore ?? false,
      ),
    );
  }
}
