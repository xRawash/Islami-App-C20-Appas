import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/usecases/get_suras_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/reciter_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/usecases/get_radio_channels_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/usecases/get_reciters_for_sura_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/radio_state.dart';

@injectable
class RadioCubit extends Cubit<RadioState> {
  final GetRadioChannelsUseCase _getRadioChannelsUseCase;
  final GetRecitersForSuraUseCase _getRecitersForSuraUseCase;
  final GetSurasUseCase _getSurasUseCase;
  final Map<int, List<ReciterEntity>> _recitersCache = {};

  RadioCubit(
    this._getRadioChannelsUseCase,
    this._getRecitersForSuraUseCase,
    this._getSurasUseCase,
  ) : super(const RadioState());

  Future<void> ensureInitialized() async {
    if (state.suras.isEmpty) {
      final suras = _getSurasUseCase(const NoParams());
      emit(state.copyWith(suras: suras));
    }
    if (state.selectedTabIndex == 0) {
      await loadRadiosIfNeeded();
    }
  }

  Future<void> loadRadiosIfNeeded() async {
    if (state.hasLoadedRadios || state.isRadioLoading) return;
    emit(state.copyWith(isRadioLoading: true));

    final result = await _getRadioChannelsUseCase(const NoParams());
    if (isClosed) return;
    result.fold(
      onFailure: (_) => emit(state.copyWith(isRadioLoading: false)),
      onSuccess: (channels) => emit(
        state.copyWith(
          radioChannels: channels,
          isRadioLoading: false,
          hasLoadedRadios: true,
          visibleRadioCount: RadioState.pageSize,
        ),
      ),
    );
  }

  Future<void> loadMoreRadios() async {
    if (state.isLoadingMoreRadios || !state.hasMoreRadios) return;
    emit(state.copyWith(isLoadingMoreRadios: true));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (isClosed) return;
    emit(
      state.copyWith(
        visibleRadioCount: state.visibleRadioCount + RadioState.pageSize,
        isLoadingMoreRadios: false,
      ),
    );
  }

  Future<void> loadMoreReciters() async {
    if (state.isLoadingMoreReciters || !state.hasMoreReciters) return;
    emit(state.copyWith(isLoadingMoreReciters: true));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (isClosed) return;
    emit(
      state.copyWith(
        visibleRecitersCount: state.visibleRecitersCount + RadioState.pageSize,
        isLoadingMoreReciters: false,
      ),
    );
  }

  void changeTab(int index) {
    emit(
      state.copyWith(
        selectedTabIndex: index,
        searchQuery: '',
        visibleRadioCount: RadioState.pageSize,
        visibleRecitersCount: RadioState.pageSize,
      ),
    );
    if (index == 0) {
      loadRadiosIfNeeded();
    }
  }

  void updateSearchQuery(String query) {
    emit(
      state.copyWith(
        searchQuery: query,
        visibleRadioCount: RadioState.pageSize,
        visibleRecitersCount: RadioState.pageSize,
      ),
    );
  }

  Future<void> selectSura(
    SuraEntity sura, {
    String initialSearchQuery = '',
  }) async {
    final suraNum = int.tryParse(sura.suraIndex) ?? 1;
    final cached = _recitersCache[suraNum];
    if (cached != null) {
      emit(
        state.copyWith(
          selectedSura: sura,
          recitersForSura: cached,
          isRecitersLoading: false,
          visibleRecitersCount: RadioState.pageSize,
          isLoadingMoreReciters: false,
          searchQuery: initialSearchQuery,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        selectedSura: sura,
        isRecitersLoading: true,
        visibleRecitersCount: RadioState.pageSize,
        isLoadingMoreReciters: false,
        searchQuery: initialSearchQuery,
      ),
    );
    final result = await _getRecitersForSuraUseCase(suraNum);
    if (isClosed) return;
    result.fold(
      onFailure: (_) => emit(
        state.copyWith(recitersForSura: const [], isRecitersLoading: false),
      ),
      onSuccess: (reciters) {
        _recitersCache[suraNum] = reciters;
        emit(
          state.copyWith(
            recitersForSura: reciters,
            isRecitersLoading: false,
            visibleRecitersCount: RadioState.pageSize,
          ),
        );
      },
    );
  }

  void clearSelectedSura() {
    emit(
      state.copyWith(
        clearSelectedSura: true,
        recitersForSura: const [],
        isRecitersLoading: false,
        visibleRecitersCount: RadioState.pageSize,
        isLoadingMoreReciters: false,
        searchQuery: '',
      ),
    );
  }

  Future<void> openPlayingSource(
    SuraEntity? playingSura, {
    String? reciterName,
  }) async {
    if (state.suras.isEmpty) {
      final suras = _getSurasUseCase(const NoParams());
      emit(state.copyWith(suras: suras));
    }

    if (playingSura == null) {
      emit(
        state.copyWith(
          selectedTabIndex: 0,
          searchQuery: '',
          visibleRadioCount: RadioState.pageSize,
        ),
      );
      await loadRadiosIfNeeded();
      return;
    }

    final targetQuery = reciterName ?? '';
    if (state.selectedSura?.suraIndex == playingSura.suraIndex &&
        state.recitersForSura.isNotEmpty) {
      emit(
        state.copyWith(
          selectedTabIndex: 1,
          searchQuery: targetQuery,
          visibleRecitersCount: RadioState.pageSize,
        ),
      );
      return;
    }

    emit(state.copyWith(selectedTabIndex: 1, searchQuery: targetQuery));
    await selectSura(playingSura, initialSearchQuery: targetQuery);
  }
}
