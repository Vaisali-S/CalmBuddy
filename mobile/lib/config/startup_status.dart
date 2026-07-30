class StartupIssue {
  final String message;
  final Object error;
  final StackTrace stackTrace;

  const StartupIssue({
    required this.message,
    required this.error,
    required this.stackTrace,
  });
}

class AppStartupStatus {
  static bool hiveReady = false;
  static bool firebaseReady = false;
  static final List<StartupIssue> issues = [];

  static void recordError(String message, Object error, StackTrace stackTrace) {
    issues.add(StartupIssue(message: message, error: error, stackTrace: stackTrace));
  }
}
