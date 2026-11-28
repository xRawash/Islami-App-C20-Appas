import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quran_app_abbas/core/services/api_response_model/Radios_response.dart';

class RadioApiServices {
  static final String _baseURL = "mp3quran.net";
  static final String _radioEndPoint = "/api/v3/radios";

  static Future<RadiosResponse> loadRadioChannels() async {
    Uri url = Uri.https(_baseURL, _radioEndPoint, {"language": "ar"});
    try {
      final response = await http.get(url).timeout(Duration(seconds: 20));
      if (response.statusCode == 200) {
        return RadiosResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Failed to load Radios");
      }
    } on TimeoutException {
      throw Exception("Request Timed Out ");
    } catch (e) {
      throw Exception("Unknown Error Occurred, Try Again ($e)");
    }
  }
}
