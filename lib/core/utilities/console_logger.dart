import 'package:logger/logger.dart';

/// Centralized logging service
class ConsoleLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 2,
      lineLength: 120,
    ),
  );

  static void ce(Object error, {String? title, String? message, String? state}) {
    _logger.e(
      '⚠️ Error: ${title ?? 'Unknown'}${message == null ? '' : ' — $message'}'
      '${state == null ? '' : ' ($state)'}',
      error: error,
      stackTrace: StackTrace.current,
    );
  }

  static void info(String message) => _logger.i(message);
  static void debug(String message) => _logger.d(message);
  static void warn(String message) => _logger.w(message);
  static void success(String message) => _logger.i('✅ $message');
}
