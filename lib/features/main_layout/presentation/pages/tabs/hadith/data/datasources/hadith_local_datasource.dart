import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/entities/hadith_entity.dart';

abstract interface class HadithLocalDataSource {
  Future<HadithEntity> loadHadith(int index);
}

@LazySingleton(as: HadithLocalDataSource)
class HadithLocalDataSourceImpl implements HadithLocalDataSource {
  const HadithLocalDataSourceImpl();

  @override
  Future<HadithEntity> loadHadith(int index) async {
    final key = "assets/files/hadith/h$index.txt";
    final hadithContent = await rootBundle.loadString(key);
    final hadithLines = hadithContent.split('\n');
    final title = hadithLines.isNotEmpty ? hadithLines[0] : '';
    if (hadithLines.isNotEmpty) {
      hadithLines.removeAt(0);
    }
    final content = hadithLines.join();
    return HadithEntity(title: title, content: content);
  }
}
