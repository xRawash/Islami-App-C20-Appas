import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/radio_channel_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/reciter_entity.dart';

class RadioState extends Equatable {
  static const int pageSize = 15;

  final int selectedTabIndex;
  final List<RadioChannelEntity> radioChannels;
  final bool isRadioLoading;
  final bool hasLoadedRadios;
  final int visibleRadioCount;
  final bool isLoadingMoreRadios;
  final List<SuraEntity> suras;
  final SuraEntity? selectedSura;
  final List<ReciterEntity> recitersForSura;
  final bool isRecitersLoading;
  final int visibleRecitersCount;
  final bool isLoadingMoreReciters;
  final String searchQuery;

  const RadioState({
    this.selectedTabIndex = 0,
    this.radioChannels = const [],
    this.isRadioLoading = false,
    this.hasLoadedRadios = false,
    this.visibleRadioCount = pageSize,
    this.isLoadingMoreRadios = false,
    this.suras = const [],
    this.selectedSura,
    this.recitersForSura = const [],
    this.isRecitersLoading = false,
    this.visibleRecitersCount = pageSize,
    this.isLoadingMoreReciters = false,
    this.searchQuery = '',
  });

  List<RadioChannelEntity> get filteredRadioChannels {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return radioChannels;
    return radioChannels
        .where((channel) => channel.name.toLowerCase().contains(query))
        .toList();
  }

  List<RadioChannelEntity> get visibleRadioChannels {
    final filtered = filteredRadioChannels;
    if (visibleRadioCount >= filtered.length) return filtered;
    return filtered.sublist(0, visibleRadioCount);
  }

  bool get hasMoreRadios => visibleRadioCount < filteredRadioChannels.length;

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

  List<ReciterEntity> get visibleReciters {
    final filtered = filteredReciters;
    if (visibleRecitersCount >= filtered.length) return filtered;
    return filtered.sublist(0, visibleRecitersCount);
  }

  bool get hasMoreReciters => visibleRecitersCount < filteredReciters.length;

  bool isPlayingItemVisible(String? playingUrl) {
    if (playingUrl == null) return false;
    if (selectedTabIndex == 0) {
      return filteredRadioChannels.any((channel) => channel.url == playingUrl);
    }
    final sura = selectedSura;
    if (sura == null) return false;
    final int suraNum = int.tryParse(sura.suraIndex) ?? 1;
    return filteredReciters
        .any((reciter) => reciter.getSuraAudioUrl(suraNum) == playingUrl);
  }

  RadioState copyWith({
    int? selectedTabIndex,
    List<RadioChannelEntity>? radioChannels,
    bool? isRadioLoading,
    bool? hasLoadedRadios,
    int? visibleRadioCount,
    bool? isLoadingMoreRadios,
    List<SuraEntity>? suras,
    SuraEntity? selectedSura,
    bool clearSelectedSura = false,
    List<ReciterEntity>? recitersForSura,
    bool? isRecitersLoading,
    int? visibleRecitersCount,
    bool? isLoadingMoreReciters,
    String? searchQuery,
  }) {
    return RadioState(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      radioChannels: radioChannels ?? this.radioChannels,
      isRadioLoading: isRadioLoading ?? this.isRadioLoading,
      hasLoadedRadios: hasLoadedRadios ?? this.hasLoadedRadios,
      visibleRadioCount: visibleRadioCount ?? this.visibleRadioCount,
      isLoadingMoreRadios: isLoadingMoreRadios ?? this.isLoadingMoreRadios,
      suras: suras ?? this.suras,
      selectedSura:
          clearSelectedSura ? null : (selectedSura ?? this.selectedSura),
      recitersForSura: recitersForSura ?? this.recitersForSura,
      isRecitersLoading: isRecitersLoading ?? this.isRecitersLoading,
      visibleRecitersCount: visibleRecitersCount ?? this.visibleRecitersCount,
      isLoadingMoreReciters:
          isLoadingMoreReciters ?? this.isLoadingMoreReciters,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        selectedTabIndex,
        radioChannels,
        isRadioLoading,
        hasLoadedRadios,
        visibleRadioCount,
        isLoadingMoreRadios,
        suras,
        selectedSura,
        recitersForSura,
        isRecitersLoading,
        visibleRecitersCount,
        isLoadingMoreReciters,
        searchQuery,
      ];
}
