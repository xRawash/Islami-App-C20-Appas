class Moshaf {
  int? id;
  String? name;
  String? server;
  int? surahTotal;
  String? surahList;

  Moshaf({
    this.id,
    this.name,
    this.server,
    this.surahTotal,
    this.surahList,
  });

  factory Moshaf.fromJson(Map<String, dynamic> json) {
    return Moshaf(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      name: json['name'] as String?,
      server: json['server'] as String?,
      surahTotal: json['surah_total'] is int
          ? json['surah_total']
          : int.tryParse(json['surah_total'].toString()),
      surahList: json['surah_list'] as String?,
    );
  }
}
