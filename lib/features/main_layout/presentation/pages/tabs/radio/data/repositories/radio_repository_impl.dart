import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/exceptions.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/data/datasources/radio_remote_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/radio_channel_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/reciter_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/repositories/radio_repository.dart';

@LazySingleton(as: RadioRepository)
class RadioRepositoryImpl implements RadioRepository {
  final RadioRemoteDataSource _remoteDataSource;

  const RadioRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<List<RadioChannelEntity>>> getRadioChannels() async {
    try {
      final channels = await _remoteDataSource.loadRadioChannels();
      return Success(channels);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message));
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<ReciterEntity>>> getRecitersForSura(int suraIndex) async {
    try {
      final reciters = await _remoteDataSource.loadRecitersForSura(suraIndex);
      return Success(reciters);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message));
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }
}
