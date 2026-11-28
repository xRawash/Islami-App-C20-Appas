import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quran_app_abbas/core/services/api_response_model/reciters_response.dart';

class RecitersApiServices {
  static const String _baseURL = "mp3quran.net";
  static const String _recitersEndPoint = "/api/v3/reciters";

  static Future<RecitersResponse> loadReciters({int? suraIndex}) async {
    Map<String, String> queryParams = {"language": "ar"};
    if (suraIndex != null) {
      queryParams["sura"] = suraIndex.toString();
    }

    Uri url = Uri.https(_baseURL, _recitersEndPoint, queryParams);
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 20));
      if (response.statusCode == 200) {
        return RecitersResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Failed to load Reciters");
      }
    } on TimeoutException {
      throw Exception("Request Timed Out");
    } catch (e) {
      throw Exception("Error loading reciters: $e");
    }
  }
}
