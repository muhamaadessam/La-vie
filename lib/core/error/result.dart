import 'failure.dart';

/// Outcome of a use case: either a [Success] carrying data or an [Err] carrying a [Failure].
abstract class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;
}
