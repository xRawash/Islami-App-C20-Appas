import 'package:flutter/material.dart';
import 'package:quran_app_abbas/core/services/api_response_model/Radios.dart';
import 'package:quran_app_abbas/core/services/api_response_model/Radios_response.dart';
import 'package:quran_app_abbas/core/services/api_response_model/reciter.dart';
import 'package:quran_app_abbas/core/services/api_response_model/reciters_response.dart';
import 'package:quran_app_abbas/core/services/radio_api_services/radio_api_services.dart';
import 'package:quran_app_abbas/core/services/reciters_api_services/reciters_api_services.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/widgets/audio_player_widget.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/widgets/custom_tab_bar.dart';
import 'package:quran_app_abbas/models/sura_model.dart';

class Radio extends StatefulWidget {
  const Radio({super.key});

  @override
  State<Radio> createState() => _RadioState();
}

class _RadioState extends State<Radio> {
  int selectedTabIndex = 0;

  List<Radios> radioChannels = [];
  bool isRadioLoading = true;

  SuraModel? selectedSura;
  List<Reciter> recitersForSura = [];
  bool isRecitersLoading = false;

  @override
  void initState() {
    super.initState();
    _loadRadioChannels();
  }

  Future<void> _loadRadioChannels() async {
    try {
      RadiosResponse response = await RadioApiServices.loadRadioChannels();
      if (mounted) {
        List<Radios> channels = response.radios ?? [];
        channels.sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
        setState(() {
          radioChannels = channels;
          isRadioLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isRadioLoading = false;
        });
      }
    }
  }

  Future<void> _loadRecitersForSura(int suraIndex) async {
    setState(() {
      isRecitersLoading = true;
    });
    try {
      RecitersResponse response =
          await RecitersApiServices.loadReciters(suraIndex: suraIndex);
      if (mounted) {
        List<Reciter> reciters = response.reciters ?? [];
        reciters.sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
        setState(() {
          recitersForSura = reciters;
          isRecitersLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          recitersForSura = [];
          isRecitersLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset(
          ImageAssets.radiBg,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Image.asset(ImageAssets.islamiLogo),
                const SizedBox(height: 16),
                CustomTabBar(
                  selectedIndex: selectedTabIndex,
                  onTabChanged: (index) {
                    setState(() {
                      selectedTabIndex = index;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: selectedTabIndex == 0
                      ? _buildRadioTab()
                      : _buildRecitersTab(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRadioTab() {
    if (isRadioLoading) {
      return const Center(
        child: CircularProgressIndicator(color: ColorsManager.gold),
      );
    }
    if (radioChannels.isEmpty) {
      return const Center(
        child: Text(
          "No Radio Channels Available",
          style: TextStyle(color: ColorsManager.gold, fontSize: 18),
        ),
      );
    }
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) => AudioPlayerWidget(
        name: radioChannels[index].name ?? '',
        url: radioChannels[index].url ?? '',
      ),
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemCount: radioChannels.length,
    );
  }

  Widget _buildRecitersTab() {
    if (selectedSura == null) {
      return ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemCount: SuraModel.suras.length,
        separatorBuilder: (context, index) => Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          height: 1,
          color: ColorsManager.ofWhite.withValues(alpha: 0.3),
        ),
        itemBuilder: (context, index) {
          final sura = SuraModel.suras[index];
          return InkWell(
            onTap: () {
              setState(() {
                selectedSura = sura;
              });
              _loadRecitersForSura(int.parse(sura.suraIndex));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(ImageAssets.suraNumberFrame),
                      Text(
                        sura.suraIndex,
                        style: const TextStyle(
                          fontSize: 14,
                          color: ColorsManager.ofWhite,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sura.suraNameEn,
                        style: const TextStyle(
                          color: ColorsManager.ofWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${sura.versesNum} Verses",
                        style: TextStyle(
                          color: ColorsManager.ofWhite.withValues(alpha: 0.7),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    sura.suraNameAr,
                    style: const TextStyle(
                      color: ColorsManager.gold,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: ColorsManager.gold,
                    size: 16,
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  selectedSura = null;
                  recitersForSura = [];
                });
              },
              icon: const Icon(
                Icons.arrow_back_ios_rounded,
                color: ColorsManager.gold,
              ),
            ),
            Expanded(
              child: Text(
                "Reciters for ${selectedSura!.suraNameEn} (${selectedSura!.suraNameAr})",
                style: const TextStyle(
                  color: ColorsManager.gold,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: isRecitersLoading
              ? const Center(
                  child: CircularProgressIndicator(color: ColorsManager.gold),
                )
              : recitersForSura.isEmpty
                  ? const Center(
                      child: Text(
                        "No Reciters found for this Sura",
                        style: TextStyle(
                          color: ColorsManager.gold,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: recitersForSura.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final reciter = recitersForSura[index];
                        final int suraNum = int.parse(selectedSura!.suraIndex);
                        final String suraAudioUrl =
                            reciter.getSuraAudioUrl(suraNum);

                        return AudioPlayerWidget(
                          name:
                              "${reciter.name ?? ''} - ${selectedSura!.suraNameAr}",
                          url: suraAudioUrl,
                        );
                      },
                    ),
        ),
      ],
    );
  }
}
