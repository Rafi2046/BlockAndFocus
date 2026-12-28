import 'failure.dart';

/// The outcome of an operation that can fail in an expected way.
///
/// Repositories return [Result]; ViewModels unwrap it into `AsyncValue`.
sealed class Result<T> {
  const Result();

  /// Runs [action] and wraps any thrown error with [onError] (an
  /// [UnexpectedFailure] by default).
  static Future<Result<T>> guard<T>(
    Future<T> Function() action, {
    Failure Function(Object error, StackTrace stackTrace)? onError,
  }) async {
    try {
      return Ok(await action());
    } catch (error, stackTrace) {
      final failure =
          onError?.call(error, stackTrace) ??
          UnexpectedFailure(cause: error, stackTrace: stackTrace);
      return Err(failure);
    }
  }

  /// Transforms a success value; failures pass through.
  Result<R> map<R>(R Function(T value) transform) => switch (this) {
    Ok(:final value) => Ok(transform(value)),
    Err(:final failure) => Err(failure),
  };

  R when<R>({
    required R Function(T value) ok,
    required R Function(Failure failure) err,
  }) => switch (this) {
    Ok(:final value) => ok(value),
    Err(:final failure) => err(failure),
  };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;
}

/// Thrown by ViewModels so a [Failure] travels inside `AsyncError`.
final class FailureException implements Exception {
  const FailureException(this.failure);

  final Failure failure;

  @override
  String toString() => 'FailureException(${failure.runtimeType})';
}
