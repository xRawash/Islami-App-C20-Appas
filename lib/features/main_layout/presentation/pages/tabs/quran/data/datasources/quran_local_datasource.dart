import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class QuranLocalDataSource {
  List<SuraEntity> getAllSuras();
  Future<List<SuraEntity>> getMostRecentSuras();
  Future<void> saveSuraIndex(String index);
}

@LazySingleton(as: QuranLocalDataSource)
class QuranLocalDataSourceImpl implements QuranLocalDataSource {
  static const String _mostRecentSurasKey = 'mostRecentSurasKey';
  final SharedPreferences _prefs;

  const QuranLocalDataSourceImpl(this._prefs);

  SuraEntity _toEntity(SuraModel model) => SuraEntity(
        suraNameEn: model.suraNameEn,
        suraNameAr: model.suraNameAr,
        versesNum: model.versesNum,
        suraIndex: model.suraIndex,
      );

  @override
  List<SuraEntity> getAllSuras() {
    return SuraModel.suras.map(_toEntity).toList();
  }

  @override
  Future<List<SuraEntity>> getMostRecentSuras() async {
    final indices = _prefs.getStringList(_mostRecentSurasKey) ?? [];
    final List<SuraEntity> result = [];
    for (final raw in indices) {
      final index = int.tryParse(raw);
      if (index != null && index >= 1 && index <= SuraModel.suras.length) {
        result.add(_toEntity(SuraModel.suras[index - 1]));
      }
    }
    return result.reversed.toList();
  }

  @override
  Future<void> saveSuraIndex(String index) async {
    final indices =
        List<String>.from(_prefs.getStringList(_mostRecentSurasKey) ?? []);
    indices.remove(index);
    indices.add(index);
    await _prefs.setStringList(_mostRecentSurasKey, indices);
  }
}
