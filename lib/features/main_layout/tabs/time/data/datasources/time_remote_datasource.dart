import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/exceptions.dart';

abstract interface class TimeRemoteDataSource {
  Future<Map<String, dynamic>> fetchPrayerTimesJson();
}

@LazySingleton(as: TimeRemoteDataSource)
class TimeRemoteDataSourceImpl implements TimeRemoteDataSource {
  static const String _baseUrl = 'https://api.aladhan.com/v1/timings';
  final http.Client _client;

  const TimeRemoteDataSourceImpl(this._client);

  @override
  Future<Map<String, dynamic>> fetchPrayerTimesJson() async {
    final position = await _getCurrentPosition();
    final double lat = position?.latitude ?? 30.0444;
    final double lng = position?.longitude ?? 31.2357;

    final url = Uri.parse('$_baseUrl?latitude=$lat&longitude=$lng');
    final response = await _client.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    throw ServerException(
      "Failed to load prayer times (Status code: ${response.statusCode}). Using default location.",
    );
  }

  Future<Position?> _getCurrentPosition() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }
      if (permission == LocationPermission.deniedForever) return null;

      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 5),
        ),
      );
    } catch (_) {
      return null;
    }
  }
}
