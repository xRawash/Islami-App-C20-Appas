import 'moshaf.dart';

class Reciter {
  int? id;
  String? name;
  String? letter;
  List<Moshaf>? moshaf;

  Reciter({this.id, this.name, this.letter, this.moshaf});

  factory Reciter.fromJson(Map<String, dynamic> json) {
    return Reciter(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      name: json['name'] as String?,
      letter: json['letter'] as String?,
      moshaf: json['moshaf'] != null
          ? (json['moshaf'] as List)
              .map((v) => Moshaf.fromJson(v as Map<String, dynamic>))
              .toList()
          : null,
    );
  }

  String get defaultAudioUrl {
    return getSuraAudioUrl(1);
  }

  String getSuraAudioUrl(int suraNumber) {
    if (moshaf != null && moshaf!.isNotEmpty) {
      String server = moshaf!.first.server ?? "";
      if (server.isNotEmpty) {
        String paddedIndex = suraNumber.toString().padLeft(3, '0');
        return "${server.endsWith('/') ? server : '$server/'}$paddedIndex.mp3";
      }
    }
    return "";
  }
}
