import 'package:equatable/equatable.dart';

class AzkarCategoryEntity extends Equatable {
  final String name;
  final String id;
  final String imagePath;

  const AzkarCategoryEntity({
    required this.name,
    required this.id,
    required this.imagePath,
  });

  @override
  List<Object?> get props => [name, id, imagePath];
}

class AzkarItemEntity extends Equatable {
  final String category;
  final int initialCount;
  final String description;
  final String reference;
  final String content;

  const AzkarItemEntity({
    required this.category,
    required this.initialCount,
    required this.description,
    required this.reference,
    required this.content,
  });

  @override
  List<Object?> get props => [
        category,
        initialCount,
        description,
        reference,
        content,
      ];
}
