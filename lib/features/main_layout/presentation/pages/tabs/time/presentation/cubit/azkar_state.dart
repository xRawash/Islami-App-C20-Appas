import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';

sealed class AzkarState extends Equatable {
  const AzkarState();

  @override
  List<Object?> get props => [];
}

final class AzkarLoading extends AzkarState {
  const AzkarLoading();
}

final class AzkarLoaded extends AzkarState {
  final List<AzkarItemEntity> items;
  final List<int> remainingCounts;

  const AzkarLoaded({
    required this.items,
    required this.remainingCounts,
  });

  @override
  List<Object?> get props => [items, remainingCounts];
}

final class AzkarError extends AzkarState {
  final String message;

  const AzkarError(this.message);

  @override
  List<Object?> get props => [message];
}
