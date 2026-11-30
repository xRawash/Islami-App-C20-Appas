import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/exceptions.dart';
import 'package:quran_app_abbas/core/services/api_response_model/Radios_response.dart';
import 'package:quran_app_abbas/core/services/api_response_model/reciters_response.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/radio_channel_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/reciter_entity.dart';

abstract interface class RadioRemoteDataSource {
  Future<List<RadioChannelEntity>> loadRadioChannels();
  Future<List<ReciterEntity>> loadRecitersForSura(int suraIndex);
}

@LazySingleton(as: RadioRemoteDataSource)
class RadioRemoteDataSourceImpl implements RadioRemoteDataSource {
  static const String _baseURL = "mp3quran.net";
  static const String _radioEndPoint = "/api/v3/radios";
  static const String _recitersEndPoint = "/api/v3/reciters";

  final http.Client _client;

  const RadioRemoteDataSourceImpl(this._client);

  @override
  Future<List<RadioChannelEntity>> loadRadioChannels() async {
    final url = Uri.https(_baseURL, _radioEndPoint, {"language": "ar"});
    try {
      final response =
          await _client.get(url).timeout(const Duration(seconds: 20));
      if (response.statusCode == 200) {
        final parsed = RadiosResponse.fromJson(jsonDecode(response.body));
        final channels = (parsed.radios ?? [])
            .map(
              (r) => RadioChannelEntity(
                id: r.id ?? 0,
                name: r.name ?? '',
                url: r.url ?? '',
              ),
            )
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));
        return channels;
      }
      throw const ServerException("Failed to load Radios");
    } on TimeoutException {
      throw const ServerException("Request Timed Out");
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException("Error loading radios: $e");
    }
  }

  @override
  Future<List<ReciterEntity>> loadRecitersForSura(int suraIndex) async {
    final url = Uri.https(_baseURL, _recitersEndPoint, {
      "language": "ar",
      "sura": suraIndex.toString(),
    });
    try {
      final response =
          await _client.get(url).timeout(const Duration(seconds: 20));
      if (response.statusCode == 200) {
        final parsed = RecitersResponse.fromJson(jsonDecode(response.body));
        final reciters = (parsed.reciters ?? [])
            .map(
              (r) => ReciterEntity(
                id: r.id ?? 0,
                name: r.name ?? '',
                serverUrl: (r.moshaf != null && r.moshaf!.isNotEmpty)
                    ? (r.moshaf!.first.server ?? '')
                    : '',
              ),
            )
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));
        return reciters;
      }
      throw const ServerException("Failed to load Reciters");
    } on TimeoutException {
      throw const ServerException("Request Timed Out");
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException("Error loading reciters: $e");
    }
  }
}
