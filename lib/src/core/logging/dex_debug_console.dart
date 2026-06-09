import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:logarte/logarte.dart';
import 'package:logging/logging.dart';

final class DexDebugConsole {
  DexDebugConsole._();

  static const String _releasePassword = String.fromEnvironment(
    'DEX_DEBUG_CONSOLE_PASSWORD',
    defaultValue: 'djdogtothemoon',
  );

  static final Logarte _instance = Logarte(
    password: kReleaseMode ? _releasePassword : null,
    ignorePassword: !kReleaseMode,
    disableDebugConsoleLogs: true,
  );
  static int _attachCount = 0;
  static bool _attachScheduled = false;
  static bool _enabled = kDebugMode;

  static bool get enabled => _enabled;

  static Logarte get instance => _instance;

  static void setEnabled(bool enabled, {BuildContext? context}) {
    if (_enabled == enabled) {
      return;
    }

    _enabled = enabled;
    if (!enabled) {
      _attachCount = 0;
      _attachScheduled = false;
      if (_instance.isOverlayAttached) {
        _instance.detachOverlay();
      }
      return;
    }

    if (context != null) {
      attach(context);
    }
  }

  static void attach(BuildContext context) {
    if (!enabled) {
      return;
    }
    _attachCount += 1;
    if (_instance.isOverlayAttached || _attachScheduled) {
      return;
    }

    _attachScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _attachScheduled = false;
      if (!context.mounted ||
          _instance.isOverlayAttached ||
          _attachCount == 0) {
        return;
      }

      _instance.attach(context: context, visible: true);
    });
  }

  static void detach() {
    if (!enabled) {
      return;
    }
    if (_attachCount > 0) {
      _attachCount -= 1;
    }
    if (_attachCount == 0 && _instance.isOverlayAttached) {
      _instance.detachOverlay();
    }
  }

  static void logRecord(LogRecord record) {
    if (!enabled) {
      return;
    }

    final StringBuffer buffer = StringBuffer(
      '[${record.level.name}] ${record.message}',
    );
    if (record.error != null) {
      buffer.write('\n${record.error}');
    }

    _instance.log(
      buffer.toString(),
      stackTrace: record.stackTrace,
      source: record.loggerName,
    );
  }
}
