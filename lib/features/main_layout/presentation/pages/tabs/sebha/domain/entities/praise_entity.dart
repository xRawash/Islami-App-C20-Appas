import 'package:equatable/equatable.dart';

class PraiseEntity extends Equatable {
  final String text;
  final bool isCustom;

  const PraiseEntity({
    required this.text,
    this.isCustom = false,
  });

  @override
  List<Object?> get props => [text, isCustom];
}
