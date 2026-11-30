import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/radio_channel_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/repositories/radio_repository.dart';

@lazySingleton
class GetRadioChannelsUseCase
    implements UseCase<List<RadioChannelEntity>, NoParams> {
  final RadioRepository _repository;

  const GetRadioChannelsUseCase(this._repository);

  @override
  Future<Result<List<RadioChannelEntity>>> call(NoParams params) {
    return _repository.getRadioChannels();
  }
}
