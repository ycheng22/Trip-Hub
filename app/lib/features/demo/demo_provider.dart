import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/remote/demo_api.dart';
import '../auth/providers/auth_provider.dart';

part 'demo_provider.g.dart';

/// For providers whose error screen has its own Retry button.
Duration? noRetry(int retryCount, Object error) => null;

/// Whether the signed-in user is an anonymous demo visitor.
@Riverpod(keepAlive: true)
bool isDemo(Ref ref) => ref.watch(authStateProvider.select((s) => s.value?.isAnonymous ?? false));

/// Makes sure a demo visitor's sample trip exists (again, if it expired). Null for real users.
@Riverpod(keepAlive: true, retry: noRetry)
Future<String?> demoSeed(Ref ref) async {
  final uid = ref.watch(authStateProvider.select((s) => (s.value?.isAnonymous ?? false) ? s.value!.uid : null));
  if (uid == null) return null;
  return ref.watch(demoApiProvider).start();
}

/// Set when "Try demo" is tapped: the trip list then opens the sample trip once.
@Riverpod(keepAlive: true)
class DemoAutoOpen extends _$DemoAutoOpen {
  @override
  bool build() => false;

  void set(bool value) => state = value;
}
