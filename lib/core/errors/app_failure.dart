import 'package:flutter_boilerplate/core/constants/failure_keys.dart';

sealed class AppFailure {
  const AppFailure(this.messageKey);

  final String messageKey;
}

final class StorageFailure extends AppFailure {
  const StorageFailure() : super(FailureKeys.storage);
}

final class UnknownFailure extends AppFailure {
  const UnknownFailure() : super(FailureKeys.unknown);
}
