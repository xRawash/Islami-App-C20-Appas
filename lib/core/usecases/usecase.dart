import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';

/// Represents the outcome of an operation that can either succeed with [T]
/// or fail with a [Failure].
sealed class Result<T> {
  const Result();

  R fold<R>({
    required R Function(Failure failure) onFailure,
    required R Function(T data) onSuccess,
  }) {
    return switch (this) {
      Success<T>(data: final data) => onSuccess(data),
      Error<T>(failure: final failure) => onFailure(failure),
    };
  }
}

final class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

final class Error<T> extends Result<T> {
  final Failure failure;
  const Error(this.failure);
}

abstract interface class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}

abstract interface class SyncUseCase<T, Params> {
  T call(Params params);
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
