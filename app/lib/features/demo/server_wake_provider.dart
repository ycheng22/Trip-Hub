import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/env.dart';

part 'server_wake_provider.g.dart';

enum ServerWake {
  /// Just asked; say nothing yet.
  checking,

  /// Slow to answer: most likely a cold start.
  waking,
  awake,
  unreachable,
}

/// Wakes the scale-to-zero backend as soon as the app opens.
@Riverpod(keepAlive: true)
class ServerWakeState extends _$ServerWakeState {
  @override
  ServerWake build() {
    unawaited(Future.microtask(_ping));
    return ServerWake.checking;
  }

  Future<void> retry() {
    state = ServerWake.checking;
    return _ping();
  }

  Future<void> _ping() async {
    final slow = Timer(const Duration(milliseconds: 1500), () {
      if (ref.mounted && state == ServerWake.checking) state = ServerWake.waking;
    });
    final dio = Dio(BaseOptions(
      baseUrl: Env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      validateStatus: (_) => true, // any answer, even 429, means the server is up
    ));
    try {
      await dio.get<dynamic>('/health');
      if (ref.mounted) state = ServerWake.awake;
    } catch (_) {
      if (ref.mounted) state = ServerWake.unreachable;
    } finally {
      slow.cancel();
      dio.close();
    }
  }
}
