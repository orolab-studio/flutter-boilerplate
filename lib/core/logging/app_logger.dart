import 'package:flutter/foundation.dart';

abstract interface class AppLogger {
  void logInfo(String message);

  void logError(String message, Object error, StackTrace stackTrace);
}

final class DebugAppLogger implements AppLogger {
  const DebugAppLogger({required this.isEnabled});

  final bool isEnabled;

  @override
  void logInfo(String message) {
    if (isEnabled && kDebugMode) {
      debugPrint(message);
    }
  }

  @override
  void logError(String message, Object error, StackTrace stackTrace) {
    if (isEnabled && kDebugMode) {
      debugPrint(message);
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    }
  }
}
