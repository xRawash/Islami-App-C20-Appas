import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/entities/hadith_entity.dart';

sealed class HadithState extends Equatable {
  const HadithState();

  @override
  List<Object?> get props => [];
}

final class HadithLoading extends HadithState {
  const HadithLoading();
}

final class HadithLoaded extends HadithState {
  final HadithEntity hadith;

  const HadithLoaded(this.hadith);

  @override
  List<Object?> get props => [hadith];
}

final class HadithError extends HadithState {
  final String message;

  const HadithError(this.message);

  @override
  List<Object?> get props => [message];
}
