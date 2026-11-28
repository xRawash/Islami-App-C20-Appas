import 'package:equatable/equatable.dart';

class HadithEntity extends Equatable {
  final String title;
  final String content;

  const HadithEntity({
    required this.title,
    required this.content,
  });

  @override
  List<Object?> get props => [title, content];
}
