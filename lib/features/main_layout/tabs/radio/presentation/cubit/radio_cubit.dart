import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/quran/domain/usecases/get_suras_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/domain/usecases/get_radio_channels_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/domain/usecases/get_reciters_for_sura_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/radio_state.dart';

@injectable
class RadioCubit extends Cubit<RadioState> {
  final GetRadioChannelsUseCase _getRadioChannelsUseCase;
  final GetRecitersForSuraUseCase _getRecitersForSuraUseCase;
  final GetSurasUseCase _getSurasUseCase;

  RadioCubit(
    this._getRadioChannelsUseCase,
    this._getRecitersForSuraUseCase,
    this._getSurasUseCase,
  ) : super(const RadioState());

  Future<void> init() async {
    final suras = _getSurasUseCase(const NoParams());
    emit(state.copyWith(suras: suras, isRadioLoading: true));

    final result = await _getRadioChannelsUseCase(const NoParams());
    if (isClosed) return;
    result.fold(
      onFailure: (_) => emit(state.copyWith(isRadioLoading: false)),
      onSuccess: (channels) => emit(
        state.copyWith(radioChannels: channels, isRadioLoading: false),
      ),
    );
  }

  void changeTab(int index) {
    emit(state.copyWith(selectedTabIndex: index, searchQuery: ''));
  }

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  Future<void> selectSura(SuraEntity sura) async {
    emit(
      state.copyWith(
        selectedSura: sura,
        isRecitersLoading: true,
        searchQuery: '',
      ),
    );
    final suraNum = int.tryParse(sura.suraIndex) ?? 1;
    final result = await _getRecitersForSuraUseCase(suraNum);
    if (isClosed) return;
    result.fold(
      onFailure: (_) => emit(
        state.copyWith(recitersForSura: const [], isRecitersLoading: false),
      ),
      onSuccess: (reciters) => emit(
        state.copyWith(recitersForSura: reciters, isRecitersLoading: false),
      ),
    );
  }

  void clearSelectedSura() {
    emit(
      state.copyWith(
        clearSelectedSura: true,
        recitersForSura: const [],
        isRecitersLoading: false,
        searchQuery: '',
      ),
    );
  }
}
