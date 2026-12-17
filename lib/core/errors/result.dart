import 'package:flutter_boilerplate/core/errors/app_failure.dart';

sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;

  T? get valueOrNull {
    final Result<T> result = this;
    return result is Success<T> ? result.value : null;
  }

  AppFailure? get failureOrNull {
    final Result<T> result = this;
    return result is Failure<T> ? result.failure : null;
  }
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.failure);

  final AppFailure failure;
}
