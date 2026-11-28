import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/domain/entities/radio_channel_entity.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/domain/entities/reciter_entity.dart';

class RadioState extends Equatable {
  final int selectedTabIndex;
  final List<RadioChannelEntity> radioChannels;
  final bool isRadioLoading;
  final List<SuraEntity> suras;
  final SuraEntity? selectedSura;
  final List<ReciterEntity> recitersForSura;
  final bool isRecitersLoading;
  final String searchQuery;

  const RadioState({
    this.selectedTabIndex = 0,
    this.radioChannels = const [],
    this.isRadioLoading = true,
    this.suras = const [],
    this.selectedSura,
    this.recitersForSura = const [],
    this.isRecitersLoading = false,
    this.searchQuery = '',
  });

  List<RadioChannelEntity> get filteredRadioChannels {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return radioChannels;
    return radioChannels
        .where((channel) => channel.name.toLowerCase().contains(query))
        .toList();
  }

  List<SuraEntity> get filteredSuras {
    final query = searchQuery.trim();
    if (query.isEmpty) return suras;
    final lower = query.toLowerCase();
    return suras
        .where(
          (sura) =>
              sura.suraNameEn.toLowerCase().contains(lower) ||
              sura.suraNameAr.contains(query),
        )
        .toList();
  }

  List<ReciterEntity> get filteredReciters {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return recitersForSura;
    return recitersForSura
        .where((reciter) => reciter.name.toLowerCase().contains(query))
        .toList();
  }

  RadioState copyWith({
    int? selectedTabIndex,
    List<RadioChannelEntity>? radioChannels,
    bool? isRadioLoading,
    List<SuraEntity>? suras,
    SuraEntity? selectedSura,
    bool clearSelectedSura = false,
    List<ReciterEntity>? recitersForSura,
    bool? isRecitersLoading,
    String? searchQuery,
  }) {
    return RadioState(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      radioChannels: radioChannels ?? this.radioChannels,
      isRadioLoading: isRadioLoading ?? this.isRadioLoading,
      suras: suras ?? this.suras,
      selectedSura:
          clearSelectedSura ? null : (selectedSura ?? this.selectedSura),
      recitersForSura: recitersForSura ?? this.recitersForSura,
      isRecitersLoading: isRecitersLoading ?? this.isRecitersLoading,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        selectedTabIndex,
        radioChannels,
        isRadioLoading,
        suras,
        selectedSura,
        recitersForSura,
        isRecitersLoading,
        searchQuery,
      ];
}
