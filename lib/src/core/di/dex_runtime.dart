import 'package:flutter_riverpod/flutter_riverpod.dart';

final class DexRuntime {
  DexRuntime._();

  static ProviderContainer _container = ProviderContainer();

  static ProviderContainer get container => _container;

  static void reset() {
    _container.dispose();
    _container = ProviderContainer();
  }

  static void dispose() {
    _container.dispose();
  }
}
