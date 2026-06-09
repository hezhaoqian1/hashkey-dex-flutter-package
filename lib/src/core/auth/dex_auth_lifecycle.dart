import 'package:flutter/foundation.dart';

enum DexAuthLifecycleStatus {
  idle,
  authenticated,
  refreshing,
  expired;

  bool get blocksBackgroundRefresh {
    return switch (this) {
      DexAuthLifecycleStatus.refreshing ||
      DexAuthLifecycleStatus.expired => true,
      _ => false,
    };
  }
}

final class DexAuthLifecycleController extends ChangeNotifier {
  DexAuthLifecycleController._();

  static final DexAuthLifecycleController instance =
      DexAuthLifecycleController._();

  DexAuthLifecycleStatus _status = DexAuthLifecycleStatus.idle;

  DexAuthLifecycleStatus get status => _status;

  void markIdle() {
    _setStatus(DexAuthLifecycleStatus.idle);
  }

  void markAuthenticated() {
    _setStatus(DexAuthLifecycleStatus.authenticated);
  }

  void markRefreshing() {
    _setStatus(DexAuthLifecycleStatus.refreshing);
  }

  void markExpired() {
    _setStatus(DexAuthLifecycleStatus.expired);
  }

  @visibleForTesting
  void reset() {
    _setStatus(DexAuthLifecycleStatus.idle, force: true);
  }

  void _setStatus(DexAuthLifecycleStatus next, {bool force = false}) {
    if (!force && _status == next) {
      return;
    }
    _status = next;
    notifyListeners();
  }
}
