import 'reciter.dart';

class RecitersResponse {
  List<Reciter>? reciters;

  RecitersResponse({this.reciters});

  factory RecitersResponse.fromJson(Map<String, dynamic> json) {
    return RecitersResponse(
      reciters: json['reciters'] != null
          ? (json['reciters'] as List)
              .map((v) => Reciter.fromJson(v as Map<String, dynamic>))
              .toList()
          : null,
    );
  }
}
