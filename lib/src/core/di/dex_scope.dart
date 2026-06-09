import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dex_runtime.dart';

class DexScope extends StatelessWidget {
  const DexScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return UncontrolledProviderScope(
      container: DexRuntime.container,
      child: child,
    );
  }
}
