import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/entities/praise_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class SebhaLocalDataSource {
  List<PraiseEntity> getPraises();
  Future<List<PraiseEntity>> addCustomPraise(String text);
  Future<List<PraiseEntity>> deleteCustomPraise(String text);
}

@LazySingleton(as: SebhaLocalDataSource)
class SebhaLocalDataSourceImpl implements SebhaLocalDataSource {
  static const String _customPraisesKey = 'custom_sebha_praises';

  static const List<String> _defaultPraises = [
    "سبحان الله",
    "الحمد لله",
    "لا إله إلا الله",
    "الله أكبر",
  ];

  final SharedPreferences _prefs;

  const SebhaLocalDataSourceImpl(this._prefs);

  @override
  List<PraiseEntity> getPraises() {
    final customList = _prefs.getStringList(_customPraisesKey) ?? const [];
    return [
      for (final text in _defaultPraises) PraiseEntity(text: text),
      for (final text in customList) PraiseEntity(text: text, isCustom: true),
    ];
  }

  @override
  Future<List<PraiseEntity>> addCustomPraise(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return getPraises();

    final customList =
        List<String>.from(_prefs.getStringList(_customPraisesKey) ?? const []);
    final alreadyExists =
        _defaultPraises.contains(trimmed) || customList.contains(trimmed);
    if (!alreadyExists) {
      customList.add(trimmed);
      await _prefs.setStringList(_customPraisesKey, customList);
    }
    return getPraises();
  }

  @override
  Future<List<PraiseEntity>> deleteCustomPraise(String text) async {
    final customList =
        List<String>.from(_prefs.getStringList(_customPraisesKey) ?? const []);
    customList.remove(text);
    await _prefs.setStringList(_customPraisesKey, customList);
    return getPraises();
  }
}
