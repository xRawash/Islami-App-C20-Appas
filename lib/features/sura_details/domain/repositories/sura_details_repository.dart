import 'package:quran_app_abbas/core/usecases/usecase.dart';

abstract interface class SuraDetailsRepository {
  Future<Result<List<String>>> loadSuraVerses(String suraIndex);
}
