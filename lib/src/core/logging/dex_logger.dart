import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'dex_debug_console.dart';

final class DexLogger {
  DexLogger._();

  static bool _configured = false;

  static void configure({
    Level? level,
    void Function(LogRecord record)? onRecord,
  }) {
    if (_configured) return;
    Logger.root.level = level ?? (kDebugMode ? Level.ALL : Level.INFO);
    Logger.root.onRecord.listen(onRecord ?? _defaultHandler);
    _configured = true;
  }

  static Logger logger(String name) => Logger('dex.$name');

  static void _defaultHandler(LogRecord record) {
    developer.log(
      record.message,
      name: record.loggerName,
      level: record.level.value,
      error: record.error,
      stackTrace: record.stackTrace,
    );
    DexDebugConsole.logRecord(record);
  }
}
