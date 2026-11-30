import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/radio_channel_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/reciter_entity.dart';

abstract interface class RadioRepository {
  Future<Result<List<RadioChannelEntity>>> getRadioChannels();
  Future<Result<List<ReciterEntity>>> getRecitersForSura(int suraIndex);
}
