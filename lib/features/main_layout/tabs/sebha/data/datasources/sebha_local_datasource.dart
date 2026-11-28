import 'package:injectable/injectable.dart';

abstract interface class SebhaLocalDataSource {
  List<String> getPraises();
}

@LazySingleton(as: SebhaLocalDataSource)
class SebhaLocalDataSourceImpl implements SebhaLocalDataSource {
  const SebhaLocalDataSourceImpl();

  @override
  List<String> getPraises() {
    return const [
      "سبحان الله",
      "الحمد لله",
      "لا إله إلا الله",
      "الله أكبر",
    ];
  }
}
