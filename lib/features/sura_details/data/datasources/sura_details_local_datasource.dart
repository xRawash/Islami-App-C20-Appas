import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

abstract interface class SuraDetailsLocalDataSource {
  Future<List<String>> loadSuraVerses(String suraIndex);
}

@LazySingleton(as: SuraDetailsLocalDataSource)
class SuraDetailsLocalDataSourceImpl implements SuraDetailsLocalDataSource {
  const SuraDetailsLocalDataSourceImpl();

  @override
  Future<List<String>> loadSuraVerses(String suraIndex) async {
    final key = "assets/files/suras/$suraIndex.txt";
    final suraContent = await rootBundle.loadString(key);
    final suraLines = suraContent.split('\n');
    final List<String> formattedVerses = [];
    for (int i = 0; i < suraLines.length; i++) {
      final line = suraLines[i].trim();
      if (line.isNotEmpty) {
        formattedVerses.add("$line ﴿${i + 1}﴾");
      }
    }
    return formattedVerses;
  }
}
