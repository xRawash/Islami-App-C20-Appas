import 'package:equatable/equatable.dart';

class SuraEntity extends Equatable {
  final String suraNameEn;
  final String suraNameAr;
  final String versesNum;
  final String suraIndex;

  const SuraEntity({
    required this.suraNameEn,
    required this.suraNameAr,
    required this.versesNum,
    required this.suraIndex,
  });

  @override
  List<Object?> get props => [suraNameEn, suraNameAr, versesNum, suraIndex];
}
